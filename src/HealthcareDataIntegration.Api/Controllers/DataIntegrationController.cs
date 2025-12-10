using Microsoft.AspNetCore.Mvc;
using HealthcareDataIntegration.Core.Interfaces;

namespace HealthcareDataIntegration.Api.Controllers;

[ApiController]
[Route("api/[controller]")]
public class DataIntegrationController : ControllerBase
{
    private readonly IDataProcessor _dataProcessor;
    private readonly IXmlValidator _xmlValidator;
    private readonly ILogger<DataIntegrationController> _logger;

    public DataIntegrationController(
        IDataProcessor dataProcessor,
        IXmlValidator xmlValidator,
        ILogger<DataIntegrationController> logger)
    {
        _dataProcessor = dataProcessor;
        _xmlValidator = xmlValidator;
        _logger = logger;
    }

    /// <summary>
    /// Transform lab data from source format to target format
    /// </summary>
    [HttpPost("transform")]
    public async Task<IActionResult> TransformLabData([FromBody] TransformRequest request)
    {
        try
        {
            _logger.LogInformation("Processing transformation from {Source} to {Target}", 
                request.SourceFormat, request.TargetFormat);

            var result = await _dataProcessor.ProcessLabDataAsync(
                request.XmlContent, 
                request.SourceFormat, 
                request.TargetFormat);

            if (!result.Success)
            {
                return BadRequest(new { errors = result.Errors });
            }

            return Ok(new 
            { 
                success = true,
                transformedXml = result.TransformedXml,
                sourceFormat = result.SourceFormat,
                targetFormat = result.TargetFormat
            });
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "Transformation failed");
            return StatusCode(500, new { error = "Transformation failed", message = ex.Message });
        }
    }

    /// <summary>
    /// Validate XML against schema
    /// </summary>
    [HttpPost("validate")]
    public async Task<IActionResult> ValidateXml([FromBody] ValidationRequest request)
    {
        try
        {
            _logger.LogInformation("Validating XML against schema: {Schema}", request.SchemaPath);

            var result = await _xmlValidator.ValidateAgainstSchemaAsync(
                request.XmlContent, 
                request.SchemaPath);

            return Ok(new
            {
                isValid = result.IsValid,
                errors = result.Errors,
                warnings = result.Warnings
            });
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "Validation failed");
            return StatusCode(500, new { error = "Validation failed", message = ex.Message });
        }
    }

    /// <summary>
    /// Get supported lab formats
    /// </summary>
    [HttpGet("formats")]
    public IActionResult GetSupportedFormats()
    {
        return Ok(new
        {
            sources = new[] { "Quest", "LabCorp", "Mayo", "HL7" },
            targets = new[] { "FHIR", "HL7", "EHR" }
        });
    }

    /// <summary>
    /// Extract patient data from XML
    /// </summary>
    [HttpPost("extract/patient")]
    public async Task<IActionResult> ExtractPatientData([FromBody] ExtractionRequest request)
    {
        try
        {
            var patientData = await _dataProcessor.ExtractPatientDataAsync(request.XmlContent);
            return Ok(patientData);
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "Patient extraction failed");
            return StatusCode(500, new { error = "Extraction failed", message = ex.Message });
        }
    }

    /// <summary>
    /// Extract lab results from XML
    /// </summary>
    [HttpPost("extract/lab-results")]
    public async Task<IActionResult> ExtractLabResults([FromBody] ExtractionRequest request)
    {
        try
        {
            var labResults = await _dataProcessor.ExtractLabResultsAsync(request.XmlContent);
            return Ok(labResults);
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "Lab results extraction failed");
            return StatusCode(500, new { error = "Extraction failed", message = ex.Message });
        }
    }
}

public record TransformRequest(string XmlContent, string SourceFormat, string TargetFormat);
public record ValidationRequest(string XmlContent, string SchemaPath);
public record ExtractionRequest(string XmlContent);
