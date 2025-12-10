namespace HealthcareDataIntegration.Core.Models;

/// <summary>
/// Represents an Electronic Health Record entry
/// </summary>
public class EHRRecord
{
    public string RecordId { get; set; } = string.Empty;
    public string PatientId { get; set; } = string.Empty;
    public DateTime RecordDate { get; set; }
    public string RecordType { get; set; } = string.Empty; // Lab, Radiology, Clinical
    public PatientData? Patient { get; set; }
    public List<LabResult> LabResults { get; set; } = new();
    public string SourceSystem { get; set; } = string.Empty;
    public string Format { get; set; } = string.Empty; // FHIR, HL7, Custom
    public string? RawXml { get; set; }
    public Dictionary<string, string> Metadata { get; set; } = new();
}
