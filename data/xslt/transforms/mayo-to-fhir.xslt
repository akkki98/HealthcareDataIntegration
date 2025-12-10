<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:mayo="http://mayo.edu/labs/v3"
    xmlns="http://hl7.org/fhir"
    exclude-result-prefixes="mayo">
    
    <xsl:output method="xml" indent="yes" encoding="UTF-8"/>
    
    <!-- Root template -->
    <xsl:template match="/mayo:MayoLabResults">
        <Bundle xmlns="http://hl7.org/fhir">
            <type value="transaction"/>
            <timestamp value="{mayo:ReportMetadata/mayo:ReportTimestamp}"/>
            
            <!-- Patient Resource -->
            <entry>
                <fullUrl value="urn:uuid:patient-{mayo:PatientDemographics/mayo:PatientIdentifier/mayo:IDValue}"/>
                <resource>
                    <xsl:call-template name="create-patient"/>
                </resource>
                <request>
                    <method value="POST"/>
                    <url value="Patient"/>
                </request>
            </entry>
            
            <!-- Observation Resources -->
            <xsl:apply-templates select="mayo:DiagnosticTests/mayo:TestPanel"/>
        </Bundle>
    </xsl:template>
    
    <!-- Patient template -->
    <xsl:template name="create-patient">
        <Patient xmlns="http://hl7.org/fhir">
            <id value="{mayo:PatientDemographics/mayo:PatientIdentifier/mayo:IDValue}"/>
            <identifier>
                <system value="http://mayo.edu/mrn"/>
                <value value="{mayo:PatientDemographics/mayo:PatientIdentifier/mayo:IDValue}"/>
            </identifier>
            <name>
                <use value="official"/>
                <family value="{mayo:PatientDemographics/mayo:Demographics/mayo:LastName}"/>
                <given value="{mayo:PatientDemographics/mayo:Demographics/mayo:FirstName}"/>
                <given value="{mayo:PatientDemographics/mayo:Demographics/mayo:MiddleName}"/>
            </name>
            <gender>
                <xsl:attribute name="value">
                    <xsl:choose>
                        <xsl:when test="mayo:PatientDemographics/mayo:Demographics/mayo:Gender='Male'">male</xsl:when>
                        <xsl:when test="mayo:PatientDemographics/mayo:Demographics/mayo:Gender='Female'">female</xsl:when>
                        <xsl:otherwise>unknown</xsl:otherwise>
                    </xsl:choose>
                </xsl:attribute>
            </gender>
            <birthDate value="{mayo:PatientDemographics/mayo:Demographics/mayo:DOB}"/>
        </Patient>
    </xsl:template>
    
    <!-- Test Panel template -->
    <xsl:template match="mayo:TestPanel">
        <xsl:variable name="panelID" select="mayo:PanelID"/>
        
        <xsl:for-each select="mayo:TestComponents/mayo:Component">
            <entry>
                <fullUrl value="urn:uuid:observation-{generate-id()}"/>
                <resource>
                    <Observation xmlns="http://hl7.org/fhir">
                        <id value="obs-{generate-id()}"/>
                        <status value="final"/>
                        <category>
                            <coding>
                                <system value="http://terminology.hl7.org/CodeSystem/observation-category"/>
                                <code value="laboratory"/>
                                <display value="Laboratory"/>
                            </coding>
                        </category>
                        <code>
                            <coding>
                                <system value="http://loinc.org"/>
                                <code value="{mayo:TestCode}"/>
                                <display value="{mayo:TestDescription}"/>
                            </coding>
                            <text value="{mayo:TestDescription}"/>
                        </code>
                        <subject>
                            <reference value="Patient/{/mayo:MayoLabResults/mayo:PatientDemographics/mayo:PatientIdentifier/mayo:IDValue}"/>
                        </subject>
                        <effectiveDateTime value="{../../mayo:SpecimenCollectionDate}"/>
                        <issued value="{../../mayo:AnalysisCompletionDate}"/>
                        <valueQuantity>
                            <value value="{mayo:ResultValue}"/>
                            <unit value="{mayo:ResultUnits}"/>
                            <system value="http://unitsofmeasure.org"/>
                            <code value="{mayo:ResultUnits}"/>
                        </valueQuantity>
                        <interpretation>
                            <coding>
                                <system value="http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation"/>
                                <code value="N"/>
                                <display value="{mayo:InterpretationFlag}"/>
                            </coding>
                        </interpretation>
                        <referenceRange>
                            <text value="{mayo:NormalRange}"/>
                        </referenceRange>
                        <note>
                            <text value="Test performed at Mayo Clinic Laboratory"/>
                        </note>
                    </Observation>
                </resource>
                <request>
                    <method value="POST"/>
                    <url value="Observation"/>
                </request>
            </entry>
        </xsl:for-each>
    </xsl:template>
    
</xsl:stylesheet>
