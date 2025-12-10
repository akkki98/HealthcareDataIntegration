namespace HealthcareDataIntegration.Core.Models;

/// <summary>
/// Represents patient demographic and identification data
/// </summary>
public class PatientData
{
    public string PatientId { get; set; } = string.Empty;
    public string FirstName { get; set; } = string.Empty;
    public string LastName { get; set; } = string.Empty;
    public DateTime DateOfBirth { get; set; }
    public string Gender { get; set; } = string.Empty;
    public string? SSN { get; set; }
    public string? MRN { get; set; }
    public Address? Address { get; set; }
    public List<ContactInfo> ContactInfo { get; set; } = new();
}

public class Address
{
    public string Street { get; set; } = string.Empty;
    public string City { get; set; } = string.Empty;
    public string State { get; set; } = string.Empty;
    public string ZipCode { get; set; } = string.Empty;
    public string Country { get; set; } = "USA";
}

public class ContactInfo
{
    public string Type { get; set; } = string.Empty; // Phone, Email, etc.
    public string Value { get; set; } = string.Empty;
}
