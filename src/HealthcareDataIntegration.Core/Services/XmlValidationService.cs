using System.Xml;
using System.Xml.Linq;
using System.Xml.Schema;
using HealthcareDataIntegration.Core.Interfaces;

namespace HealthcareDataIntegration.Core.Services;

/// <summary>
/// Service for XML validation operations
/// </summary>
public class XmlValidationService : IXmlValidator
{
    public async Task<ValidationResult> ValidateAgainstSchemaAsync(string xmlContent, string schemaPath)
    {
        return await Task.Run(() =>
        {
            var result = new ValidationResult { IsValid = true };

            try
            {
                // Load schema
                var schemas = new XmlSchemaSet();
                schemas.Add(null, schemaPath);

                // Load and validate XML
                var doc = XDocument.Parse(xmlContent);
                doc.Validate(schemas, (sender, args) =>
                {
                    result.IsValid = false;
                    if (args.Severity == XmlSeverityType.Error)
                    {
                        result.Errors.Add(args.Message);
                    }
                    else
                    {
                        result.Warnings.Add(args.Message);
                    }
                });
            }
            catch (Exception ex)
            {
                result.IsValid = false;
                result.Errors.Add($"Validation error: {ex.Message}");
            }

            return result;
        });
    }

    public bool IsWellFormed(string xmlContent)
    {
        try
        {
            XDocument.Parse(xmlContent);
            return true;
        }
        catch
        {
            return false;
        }
    }

    public async Task<ValidationResult> ValidateWithSchematronAsync(string xmlContent, string schematronPath)
    {
        // Placeholder for Schematron validation
        // In production, you'd use a library like NMatrix.Schematron
        return await Task.Run(() => new ValidationResult 
        { 
            IsValid = true,
            Warnings = new List<string> { "Schematron validation not yet implemented" }
        });
    }
}
