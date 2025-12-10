# Healthcare Data Integration System

## 🏥 Overview
**MediCare Solutions** - Hospital Data Integration Platform

This system processes patient data from 15+ different lab systems, standardizes, validates, and transforms data into various formats for EHR (Electronic Health Records) integration.

## 📋 Features
- ✅ XML parsing and validation using XSD schemas
- ✅ XSLT transformations for multiple lab formats (Quest, LabCorp, Mayo Clinic)
- ✅ FHIR and HL7 support
- ✅ RESTful API for data integration
- ✅ Comprehensive testing suite
- ✅ Real-time data transformation pipeline

## 🚀 Getting Started

### Prerequisites
- .NET 8.0 SDK
- Visual Studio 2022 or VS Code
- Basic knowledge of XML, XSLT, and C#

### Installation
1. Clone the repository
```bash
git clone <repository-url>
cd HealthcareDataIntegration
```

2. Open solution in Visual Studio
```bash
start HealthcareDataIntegration.sln
```

3. Restore NuGet packages
```bash
dotnet restore
```

4. Build the solution
```bash
dotnet build
```

5. Run the API project
```bash
dotnet run --project src/HealthcareDataIntegration.Api
```

## 📁 Project Structure
```
├── src/
│   ├── HealthcareDataIntegration.Api         # REST API endpoints
│   ├── HealthcareDataIntegration.Core        # Business logic and services
│   ├── HealthcareDataIntegration.Infrastructure # Data access and integrations
│   └── HealthcareDataIntegration.Tests       # Unit and integration tests
├── data/
│   ├── xml/                                  # Sample XML files
│   ├── xslt/                                 # XSLT transformation templates
│   └── schemas/                              # XSD and Schematron validation
└── docs/                                     # Documentation
```

## 🔧 Technologies
- **.NET 8.0** - Core framework
- **ASP.NET Core Web API** - RESTful services
- **System.Xml.Linq** - XML processing
- **System.Xml.Xsl** - XSLT transformations
- **xUnit** - Unit testing
- **Moq** - Mocking framework

## 📚 Lab Systems Supported
1. **Quest Diagnostics** - Complete blood count, metabolic panels
2. **LabCorp** - Lipid panels, hormone tests
3. **Mayo Clinic** - Specialized diagnostic tests
4. **Generic HL7** - Standard HL7 v2.x messages
5. **FHIR** - Fast Healthcare Interoperability Resources

## 🔄 Transformation Pipeline
```
Lab XML → Validation → XSLT Transform → FHIR/HL7 → EHR Integration
```

## 📖 Documentation
- [Lab Guide](docs/lab-guide.md) - Complete lab scenarios
- [Transformation Mappings](docs/transformation-mappings.md) - Field mappings
- [Architecture](docs/architecture.md) - System design

## 🧪 Running Tests
```bash
dotnet test
```

## 📝 API Endpoints
- `POST /api/integration/transform` - Transform lab data
- `POST /api/integration/validate` - Validate XML against schema
- `GET /api/integration/formats` - List supported formats

## 🤝 Contributing
This is a lab/demo project for learning XML and XSLT with GitHub Copilot.

## 📄 License
MIT License - Educational purposes

## 👥 Contact
MediCare Solutions - Healthcare Data Integration Team
