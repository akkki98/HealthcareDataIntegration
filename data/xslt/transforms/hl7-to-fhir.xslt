<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:fhir="http://hl7.org/fhir"
                xmlns:hl7="urn:hl7-org:v3"
                exclude-result-prefixes="hl7">
    
    <xsl:output method="xml" indent="yes" encoding="UTF-8"/>
    
    <!-- Root template -->
    <xsl:template match="/">
        <Bundle xmlns="http://hl7.org/fhir">
            <id value="{generate-id()}"/>
            <type value="collection"/>
            <timestamp value="{current-dateTime()}"/>
            <xsl:apply-templates select="//hl7:ClinicalDocument"/>
        </Bundle>
    </xsl:template>
    
    <!-- Transform HL7 CDA Document to FHIR -->
    <xsl:template match="hl7:ClinicalDocument">
        <!-- Create DiagnosticReport from document -->
        <entry>
            <resource>
                <DiagnosticReport>
                    <id value="{hl7:id/@root}"/>
                    <status value="final"/>
                    <category>
                        <coding>
                            <system value="http://terminology.hl7.org/CodeSystem/v2-0074"/>
                            <code value="LAB"/>
                            <display value="Laboratory"/>
                        </coding>
                    </category>
                    <code>
                        <coding>
                            <system value="http://loinc.org"/>
                            <code value="{hl7:code/@code}"/>
                            <display value="{hl7:code/@displayName}"/>
                        </coding>
                    </code>
                    <subject>
                        <reference value="Patient/{hl7:recordTarget/hl7:patientRole/hl7:id/@extension}"/>
                    </subject>
                    <effectiveDateTime value="{hl7:effectiveTime/@value}"/>
                    <issued value="{hl7:effectiveTime/@value}"/>
                    <performer>
                        <reference value="Practitioner/{hl7:author/hl7:assignedAuthor/hl7:id/@extension}"/>
                    </performer>
                    <result>
                        <xsl:for-each select=".//hl7:observation">
                            <reference value="Observation/{generate-id()}"/>
                        </xsl:for-each>
                    </result>
                </DiagnosticReport>
            </resource>
        </entry>
        
        <!-- Create Patient resource -->
        <xsl:apply-templates select="hl7:recordTarget/hl7:patientRole"/>
        
        <!-- Create Practitioner resource -->
        <xsl:apply-templates select="hl7:author/hl7:assignedAuthor"/>
        
        <!-- Create Observation resources -->
        <xsl:apply-templates select=".//hl7:observation"/>
    </xsl:template>
    
    <!-- Patient transformation -->
    <xsl:template match="hl7:patientRole">
        <entry>
            <resource>
                <Patient>
                    <id value="{hl7:id/@extension}"/>
                    <name>
                        <family value="{hl7:patient/hl7:name/hl7:family}"/>
                        <xsl:for-each select="hl7:patient/hl7:name/hl7:given">
                            <given value="{.}"/>
                        </xsl:for-each>
                    </name>
                    <gender>
                        <xsl:choose>
                            <xsl:when test="hl7:patient/hl7:administrativeGenderCode/@code = 'M'">male</xsl:when>
                            <xsl:when test="hl7:patient/hl7:administrativeGenderCode/@code = 'F'">female</xsl:when>
                            <xsl:otherwise>unknown</xsl:otherwise>
                        </xsl:choose>
                    </gender>
                    <birthDate value="{substring(hl7:patient/hl7:birthTime/@value, 1, 8)}"/>
                    <xsl:if test="hl7:addr">
                        <address>
                            <line value="{hl7:addr/hl7:streetAddressLine}"/>
                            <city value="{hl7:addr/hl7:city}"/>
                            <state value="{hl7:addr/hl7:state}"/>
                            <postalCode value="{hl7:addr/hl7:postalCode}"/>
                        </address>
                    </xsl:if>
                </Patient>
            </resource>
        </entry>
    </xsl:template>
    
    <!-- Practitioner transformation -->
    <xsl:template match="hl7:assignedAuthor">
        <entry>
            <resource>
                <Practitioner>
                    <id value="{hl7:id/@extension}"/>
                    <name>
                        <text value="{hl7:assignedPerson/hl7:name}"/>
                    </name>
                    <xsl:if test="hl7:representedOrganization">
                        <qualification>
                            <code>
                                <text value="{hl7:representedOrganization/hl7:name}"/>
                            </code>
                        </qualification>
                    </xsl:if>
                </Practitioner>
            </resource>
        </entry>
    </xsl:template>
    
    <!-- Observation transformation -->
    <xsl:template match="hl7:observation">
        <entry>
            <resource>
                <Observation>
                    <id value="{generate-id()}"/>
                    <status value="final"/>
                    <category>
                        <coding>
                            <system value="http://terminology.hl7.org/CodeSystem/observation-category"/>
                            <code value="laboratory"/>
                        </coding>
                    </category>
                    <code>
                        <coding>
                            <system value="http://loinc.org"/>
                            <code value="{hl7:code/@code}"/>
                            <display value="{hl7:code/@displayName}"/>
                        </coding>
                    </code>
                    <subject>
                        <reference value="Patient/{ancestor::hl7:ClinicalDocument/hl7:recordTarget/hl7:patientRole/hl7:id/@extension}"/>
                    </subject>
                    <effectiveDateTime value="{hl7:effectiveTime/@value}"/>
                    <xsl:choose>
                        <xsl:when test="hl7:value[@xsi:type='PQ']">
                            <valueQuantity>
                                <value value="{hl7:value/@value}"/>
                                <unit value="{hl7:value/@unit}"/>
                            </valueQuantity>
                        </xsl:when>
                        <xsl:otherwise>
                            <valueString value="{hl7:value}"/>
                        </xsl:otherwise>
                    </xsl:choose>
                    <xsl:if test="hl7:interpretationCode">
                        <interpretation>
                            <coding>
                                <system value="http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation"/>
                                <code value="{hl7:interpretationCode/@code}"/>
                            </coding>
                        </interpretation>
                    </xsl:if>
                    <xsl:if test="hl7:referenceRange">
                        <referenceRange>
                            <text value="{hl7:referenceRange/hl7:observationRange/hl7:text}"/>
                        </referenceRange>
                    </xsl:if>
                </Observation>
            </resource>
        </entry>
    </xsl:template>
    
</xsl:stylesheet>