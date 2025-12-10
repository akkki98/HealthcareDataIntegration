<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:lc="http://labcorp.com/results/v2"
    xmlns="http://hl7.org/fhir"
    exclude-result-prefixes="lc">
    
    <xsl:output method="xml" indent="yes" encoding="UTF-8"/>
    
    <!-- Root template -->
    <xsl:template match="/lc:LabCorpReport">
        <Bundle xmlns="http://hl7.org/fhir">
            <type value="transaction"/>
            <timestamp>
                <xsl:attribute name="value">
                    <xsl:value-of select="lc:Header/lc:TestDate"/>T00:00:00Z
                </xsl:attribute>
            </timestamp>
            
            <!-- Patient Resource -->
            <entry>
                <fullUrl value="urn:uuid:patient-{lc:PatientInfo/lc:MRN}"/>
                <resource>
                    <xsl:call-template name="create-patient"/>
                </resource>
                <request>
                    <method value="POST"/>
                    <url value="Patient"/>
                </request>
            </entry>
            
            <!-- Observation Resources -->
            <xsl:apply-templates select="lc:LabResults/lc:Panel"/>
        </Bundle>
    </xsl:template>
    
    <!-- Patient template -->
    <xsl:template name="create-patient">
        <Patient xmlns="http://hl7.org/fhir">
            <id value="{lc:PatientInfo/lc:MRN}"/>
            <identifier>
                <system value="http://hospital.org/mrn"/>
                <value value="{lc:PatientInfo/lc:MRN}"/>
            </identifier>
            <name>
                <use value="official"/>
                <family value="{lc:PatientInfo/lc:Name/lc:Family}"/>
                <given value="{lc:PatientInfo/lc:Name/lc:Given}"/>
            </name>
            <gender>
                <xsl:attribute name="value">
                    <xsl:choose>
                        <xsl:when test="lc:PatientInfo/lc:Sex='F'">female</xsl:when>
                        <xsl:when test="lc:PatientInfo/lc:Sex='M'">male</xsl:when>
                        <xsl:otherwise>unknown</xsl:otherwise>
                    </xsl:choose>
                </xsl:attribute>
            </gender>
            <birthDate value="{lc:PatientInfo/lc:BirthDate}"/>
            <telecom>
                <xsl:if test="lc:PatientInfo/lc:ContactDetails/lc:Phone">
                    <system value="phone"/>
                    <value value="{lc:PatientInfo/lc:ContactDetails/lc:Phone}"/>
                </xsl:if>
            </telecom>
            <telecom>
                <xsl:if test="lc:PatientInfo/lc:ContactDetails/lc:Email">
                    <system value="email"/>
                    <value value="{lc:PatientInfo/lc:ContactDetails/lc:Email}"/>
                </xsl:if>
            </telecom>
        </Patient>
    </xsl:template>
    
    <!-- Panel template -->
    <xsl:template match="lc:Panel">
        <xsl:variable name="panelCode" select="lc:PanelCode"/>
        
        <xsl:for-each select="lc:Observations/lc:Observation">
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
                                <code value="{lc:ObsCode}"/>
                                <display value="{lc:ObsName}"/>
                            </coding>
                            <text value="{lc:ObsName}"/>
                        </code>
                        <subject>
                            <reference value="Patient/{/lc:LabCorpReport/lc:PatientInfo/lc:MRN}"/>
                        </subject>
                        <effectiveDateTime value="{../../lc:CollectedDateTime}"/>
                        <issued value="{../../lc:CompletedDateTime}"/>
                        <valueQuantity>
                            <value value="{lc:ObsValue}"/>
                            <unit value="{lc:ObsUnit}"/>
                            <system value="http://unitsofmeasure.org"/>
                            <code value="{lc:ObsUnit}"/>
                        </valueQuantity>
                        <interpretation>
                            <coding>
                                <system value="http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation"/>
                                <code value="{lc:Flag}"/>
                            </coding>
                        </interpretation>
                        <referenceRange>
                            <text value="{lc:RefRange}"/>
                        </referenceRange>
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
