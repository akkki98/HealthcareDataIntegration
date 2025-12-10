using System.Xml.Linq;
using HealthcareDataIntegration.Core.Interfaces;
using HealthcareDataIntegration.Core.Models;

namespace HealthcareDataIntegration.Core.Services;

/// <summary>
/// Service for processing healthcare data
/// </summary>
public class DataProcessingService : IDataProcessor
{
    private readonly IXsltTransformer _xsltTransformer;
    private readonly IXmlValidator _xmlValidator;
    private readonly string _dataPath;

    public DataProcessingService(IXsltTransformer xsltTransformer, IXmlValidator xmlValidator)
    {
        _xsltTransformer = xsltTransformer;
        _xmlValidator = xmlValidator;
        _dataPath = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "..", "..", "..", "..", "..", "data");
    }

    public async Task<ProcessingResult> ProcessLabDataAsync(string xmlContent, string sourceFormat, string targetFormat)
    {
        var result = new ProcessingResult
        {
            SourceFormat = sourceFormat,
            TargetFormat = targetFormat
        };

        try
        {
            // Validate input
            if (!_xmlValidator.IsWellFormed(xmlContent))
            {
                result.Errors.Add("Input XML is not well-formed");
                return result;
            }

            // Determine XSLT file
            var xsltFileName = $"{sourceFormat.ToLower()}-to-{targetFormat.ToLower()}.xslt";
            var xsltPath = Path.Combine(_dataPath, "xslt", "transforms", xsltFileName);

            if (!File.Exists(xsltPath))
            {
                result.Errors.Add($"XSLT transformation file not found: {xsltFileName}");
                return result;
            }

            // Transform
            result.TransformedXml = await _xsltTransformer.TransformAsync(xmlContent, xsltPath);
            result.Success = true;
        }
        catch (Exception ex)
        {
            result.Errors.Add($"Processing failed: {ex.Message}");
        }

        return result;
    }

    public async Task<PatientData> ExtractPatientDataAsync(string xmlContent)
    {
        return await Task.Run(() =>
        {
            var doc = XDocument.Parse(xmlContent);
            var patient = new PatientData();

            // Extract patient data based on XML structure
            // This is a simplified example - would need format-specific logic
            var patientElement = doc.Descendants().FirstOrDefault(e => e.Name.LocalName == "Patient");
            if (patientElement != null)
            {
                patient.PatientId = patientElement.Element("PatientID")?.Value ?? string.Empty;
                patient.FirstName = patientElement.Element("FirstName")?.Value ?? string.Empty;
                patient.LastName = patientElement.Element("LastName")?.Value ?? string.Empty;
                
                if (DateTime.TryParse(patientElement.Element("DateOfBirth")?.Value, out var dob))
                {
                    patient.DateOfBirth = dob;
                }
                
                patient.Gender = patientElement.Element("Gender")?.Value ?? string.Empty;
            }

            return patient;
        });
    }

    public async Task<List<LabResult>> ExtractLabResultsAsync(string xmlContent)
    {
        return await Task.Run(() =>
        {
            var results = new List<LabResult>();
            var doc = XDocument.Parse(xmlContent);

            // Extract lab results - simplified example
            var testElements = doc.Descendants().Where(e => e.Name.LocalName == "Test");
            foreach (var test in testElements)
            {
                var labResult = new LabResult
                {
                    TestCode = test.Element("TestCode")?.Value ?? string.Empty,
                    TestName = test.Element("TestName")?.Value ?? string.Empty,
                };

                if (DateTime.TryParse(test.Element("CollectionDate")?.Value, out var collectionDate))
                {
                    labResult.CollectionDate = collectionDate;
                }

                results.Add(labResult);
            }

            return results;
        });
    }
}
