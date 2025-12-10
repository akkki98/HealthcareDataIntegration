using HealthcareDataIntegration.Core.Models;

namespace HealthcareDataIntegration.Core.Interfaces;

/// <summary>
/// Interface for data processing operations
/// </summary>
public interface IDataProcessor
{
    /// <summary>
    /// Processes lab data from source format to target format
    /// </summary>
    /// <param name="xmlContent">Source XML content</param>
    /// <param name="sourceFormat">Source format (Quest, LabCorp, Mayo, etc.)</param>
    /// <param name="targetFormat">Target format (FHIR, HL7, EHR)</param>
    /// <returns>Processed data result</returns>
    Task<ProcessingResult> ProcessLabDataAsync(string xmlContent, string sourceFormat, string targetFormat);

    /// <summary>
    /// Extracts patient data from XML
    /// </summary>
    /// <param name="xmlContent">XML content</param>
    /// <returns>Patient data model</returns>
    Task<PatientData> ExtractPatientDataAsync(string xmlContent);

    /// <summary>
    /// Extracts lab results from XML
    /// </summary>
    /// <param name="xmlContent">XML content</param>
    /// <returns>List of lab results</returns>
    Task<List<LabResult>> ExtractLabResultsAsync(string xmlContent);
}

public class ProcessingResult
{
    public bool Success { get; set; }
    public string? TransformedXml { get; set; }
    public List<string> Errors { get; set; } = new();
    public string SourceFormat { get; set; } = string.Empty;
    public string TargetFormat { get; set; } = string.Empty;
}
