namespace HealthcareDataIntegration.Core.Interfaces;

/// <summary>
/// Interface for XSLT transformation operations
/// </summary>
public interface IXsltTransformer
{
    /// <summary>
    /// Transforms XML using the specified XSLT file
    /// </summary>
    /// <param name="xmlContent">Input XML content</param>
    /// <param name="xsltPath">Path to XSLT transformation file</param>
    /// <returns>Transformed XML as string</returns>
    Task<string> TransformAsync(string xmlContent, string xsltPath);

    /// <summary>
    /// Transforms XML with parameters
    /// </summary>
    /// <param name="xmlContent">Input XML content</param>
    /// <param name="xsltPath">Path to XSLT file</param>
    /// <param name="parameters">Dictionary of XSLT parameters</param>
    /// <returns>Transformed XML as string</returns>
    Task<string> TransformWithParametersAsync(string xmlContent, string xsltPath, Dictionary<string, object> parameters);
}
