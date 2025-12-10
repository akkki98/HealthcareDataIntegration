using System.Xml.Linq;

namespace HealthcareDataIntegration.Infrastructure.Parsers;

/// <summary>
/// Utility class for XML parsing operations
/// </summary>
public class XmlParser
{
    /// <summary>
    /// Parse XML file and return as XDocument
    /// </summary>
    public XDocument ParseFile(string filePath)
    {
        if (!File.Exists(filePath))
        {
            throw new FileNotFoundException($"XML file not found: {filePath}");
        }

        return XDocument.Load(filePath);
    }

    /// <summary>
    /// Parse XML string and return as XDocument
    /// </summary>
    public XDocument ParseString(string xmlContent)
    {
        return XDocument.Parse(xmlContent);
    }

    /// <summary>
    /// Extract value from XML using XPath-like element navigation
    /// </summary>
    public string? GetElementValue(XDocument doc, string elementName)
    {
        return doc.Descendants()
            .FirstOrDefault(e => e.Name.LocalName == elementName)?
            .Value;
    }

    /// <summary>
    /// Extract multiple values from XML
    /// </summary>
    public IEnumerable<string> GetElementValues(XDocument doc, string elementName)
    {
        return doc.Descendants()
            .Where(e => e.Name.LocalName == elementName)
            .Select(e => e.Value);
    }

    /// <summary>
    /// Get element with specific attribute value
    /// </summary>
    public XElement? GetElementByAttribute(XDocument doc, string elementName, string attributeName, string attributeValue)
    {
        return doc.Descendants()
            .FirstOrDefault(e => 
                e.Name.LocalName == elementName && 
                e.Attribute(attributeName)?.Value == attributeValue);
    }

    /// <summary>
    /// Convert XDocument to formatted string
    /// </summary>
    public string ToFormattedString(XDocument doc)
    {
        return doc.ToString(SaveOptions.None);
    }
}
