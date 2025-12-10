using System.Xml;
using System.Xml.Xsl;
using System.Xml.Linq;
using HealthcareDataIntegration.Core.Interfaces;

namespace HealthcareDataIntegration.Core.Services;

/// <summary>
/// Service for XSLT transformation operations
/// </summary>
public class XsltTransformationService : IXsltTransformer
{
    public async Task<string> TransformAsync(string xmlContent, string xsltPath)
    {
        return await Task.Run(() =>
        {
            try
            {
                // Load XSLT
                var xslt = new XslCompiledTransform();
                xslt.Load(xsltPath);

                // Load XML
                var xmlDoc = XDocument.Parse(xmlContent);

                // Transform
                using var writer = new StringWriter();
                using var xmlWriter = XmlWriter.Create(writer, new XmlWriterSettings { Indent = true });
                xslt.Transform(xmlDoc.CreateReader(), xmlWriter);

                return writer.ToString();
            }
            catch (Exception ex)
            {
                throw new InvalidOperationException($"XSLT transformation failed: {ex.Message}", ex);
            }
        });
    }

    public async Task<string> TransformWithParametersAsync(string xmlContent, string xsltPath, Dictionary<string, object> parameters)
    {
        return await Task.Run(() =>
        {
            try
            {
                var xslt = new XslCompiledTransform();
                xslt.Load(xsltPath);

                var xmlDoc = XDocument.Parse(xmlContent);

                // Create argument list with parameters
                var args = new XsltArgumentList();
                foreach (var param in parameters)
                {
                    args.AddParam(param.Key, string.Empty, param.Value);
                }

                using var writer = new StringWriter();
                using var xmlWriter = XmlWriter.Create(writer, new XmlWriterSettings { Indent = true });
                xslt.Transform(xmlDoc.CreateReader(), args, xmlWriter);

                return writer.ToString();
            }
            catch (Exception ex)
            {
                throw new InvalidOperationException($"XSLT transformation with parameters failed: {ex.Message}", ex);
            }
        });
    }
}
