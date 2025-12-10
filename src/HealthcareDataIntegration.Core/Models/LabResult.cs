namespace HealthcareDataIntegration.Core.Models;

/// <summary>
/// Represents a laboratory test result
/// </summary>
public class LabResult
{
    public string TestId { get; set; } = string.Empty;
    public string TestCode { get; set; } = string.Empty;
    public string TestName { get; set; } = string.Empty;
    public DateTime CollectionDate { get; set; }
    public DateTime? ResultDate { get; set; }
    public string Status { get; set; } = string.Empty; // Normal, Abnormal, Critical
    public List<Observation> Observations { get; set; } = new();
    public string? OrderingPhysician { get; set; }
    public string? LabSystem { get; set; }
}

public class Observation
{
    public string ComponentCode { get; set; } = string.Empty;
    public string ComponentName { get; set; } = string.Empty;
    public string Value { get; set; } = string.Empty;
    public string Unit { get; set; } = string.Empty;
    public string? ReferenceRange { get; set; }
    public string Status { get; set; } = string.Empty; // Normal, High, Low, Critical
    public string? Notes { get; set; }
}
