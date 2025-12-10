namespace HealthcareDataIntegration.Core.Interfaces;

/// <summary>
/// Interface for XML validation operations
/// </summary>
public interface IXmlValidator
{
    /// <summary>
    /// Validates XML against XSD schema
    /// </summary>
    /// <param name="xmlContent">XML content to validate</param>
    /// <param name="schemaPath">Path to XSD schema file</param>
    /// <returns>Validation result with errors if any</returns>
    Task<ValidationResult> ValidateAgainstSchemaAsync(string xmlContent, string schemaPath);

    /// <summary>
    /// Validates XML is well-formed
    /// </summary>
    /// <param name="xmlContent">XML content to validate</param>
    /// <returns>True if well-formed, false otherwise</returns>
    bool IsWellFormed(string xmlContent);

    /// <summary>
    /// Validates using Schematron rules
    /// </summary>
    /// <param name="xmlContent">XML content to validate</param>
    /// <param name="schematronPath">Path to Schematron file</param>
    /// <returns>Validation result</returns>
    Task<ValidationResult> ValidateWithSchematronAsync(string xmlContent, string schematronPath);
}

public class ValidationResult
{
    public bool IsValid { get; set; }
    public List<string> Errors { get; set; } = new();
    public List<string> Warnings { get; set; } = new();
}
