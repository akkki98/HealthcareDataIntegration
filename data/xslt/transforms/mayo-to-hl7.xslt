<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:mayo="http://mayoclinic.com/lab/results"
                xmlns:hl7="urn:hl7-org:v3"
                exclude-result-prefixes="mayo">
    
    <xsl:output method="xml" indent="yes" encoding="UTF-8"/>
    
    <!-- Root template -->
    <xsl:template match="/">
        <ClinicalDocument xmlns="urn:hl7-org:v3">
            <realmCode code="US"/>
            <typeId root="2.16.840.1.113883.1.3" extension="POCD_HD000040"/>
            <templateId root="2.16.840.1.113883.10.20.22.1.1"/>
            <id root="{mayo:ReportInfo/mayo:ReportID}"/>
            <code code="11502-2" codeSystem="2.16.840.1.113883.6.1" 
                  codeSystemName="LOINC" displayName="Laboratory report"/>
            <title>Laboratory Report</title>
            <effectiveTime value="{format-dateTime(xs:dateTime(mayo:ReportInfo/mayo:ReportDateTime), '[Y0001][M01][D01][H01][m01][s01]')}"/>
            <confidentialityCode code="N" codeSystem="2.16.840.1.113883.5.25"/>
            <languageCode code="en-US"/>
            
            <xsl:apply-templates select="//mayo:PatientInfo"/>
            <xsl:apply-templates select="//mayo:OrderDetails/mayo:OrderingProvider"/>
            
            <component>
                <structuredBody>
                    <component>
                        <section>
                            <templateId root="2.16.840.1.113883.10.20.22.2.3.1"/>
                            <code code="30954-2" codeSystem="2.16.840.1.113883.6.1" 
                                  codeSystemName="LOINC" displayName="Relevant diagnostic tests and laboratory data"/>
                            <title>Laboratory Results</title>
                            <text>
                                <xsl:apply-templates select="//mayo:TestResults" mode="narrative"/>
                            </text>
                            <xsl:apply-templates select="//mayo:TestResults"/>
                        </section>
                    </component>
                </structuredBody>
            </component>
        </ClinicalDocument>
    </xsl:template>
    
    <!-- Patient template -->
    <xsl:template match="mayo:PatientInfo">
        <recordTarget>
            <patientRole>
                <id root="2.16.840.1.113883.4.1" extension="{mayo:MRN}"/>
                <xsl:apply-templates select="mayo:ContactInfo/mayo:Address"/>
                <patient>
                    <name>
                        <given><xsl:value-of select="mayo:Demographics/mayo:FirstName"/></given>
                        <xsl:if test="mayo:Demographics/mayo:MiddleName">
                            <given><xsl:value-of select="mayo:Demographics/mayo:MiddleName"/></given>
                        </xsl:if>
                        <family><xsl:value-of select="mayo:Demographics/mayo:LastName"/></family>
                    </name>
                    <administrativeGenderCode>
                        <xsl:attribute name="code">
                            <xsl:choose>
                                <xsl:when test="mayo:Demographics/mayo:Gender = 'Male'">M</xsl:when>
                                <xsl:when test="mayo:Demographics/mayo:Gender = 'Female'">F</xsl:when>
                                <xsl:otherwise>U</xsl:otherwise>
                            </xsl:choose>
                        </xsl:attribute>
                        <xsl:attribute name="codeSystem">2.16.840.1.113883.5.1</xsl:attribute>
                    </administrativeGenderCode>
                    <birthTime value="{format-date(xs:date(mayo:Demographics/mayo:DOB), '[Y0001][M01][D01]')}"/>
                </patient>
            </patientRole>
        </recordTarget>
    </xsl:template>
    
    <!-- Address template -->
    <xsl:template match="mayo:Address">
        <addr>
            <streetAddressLine><xsl:value-of select="mayo:Street"/></streetAddressLine>
            <city><xsl:value-of select="mayo:City"/></city>
            <state><xsl:value-of select="mayo:State"/></state>
            <postalCode><xsl:value-of select="mayo:Zip"/></postalCode>
        </addr>
    </xsl:template>
    
    <!-- Provider template -->
    <xsl:template match="mayo:OrderingProvider">
        <author>
            <time value="{format-dateTime(xs:dateTime(../mayo:OrderDateTime), '[Y0001][M01][D01][H01][m01][s01]')}"/>
            <assignedAuthor>
                <id root="2.16.840.1.113883.4.6" extension="{mayo:ProviderID}"/>
                <assignedPerson>
                    <name>
                        <xsl:value-of select="mayo:ProviderName"/>
                    </name>
                </assignedPerson>
                <representedOrganization>
                    <name><xsl:value-of select="mayo:Department"/></name>
                </representedOrganization>
            </assignedAuthor>
        </author>
    </xsl:template>
    
    <!-- Test Results narrative template -->
    <xsl:template match="mayo:TestResults" mode="narrative">
        <table border="1">
            <thead>
                <tr>
                    <th>Test</th>
                    <th>Result</th>
                    <th>Units</th>
                    <th>Flag</th>
                    <th>Reference Range</th>
                </tr>
            </thead>
            <tbody>
                <xsl:for-each select="mayo:TestPanel/mayo:Tests/mayo:Test">
                    <tr>
                        <td><xsl:value-of select="mayo:TestName"/></td>
                        <td><xsl:value-of select="mayo:ResultValue"/></td>
                        <td><xsl:value-of select="mayo:Units"/></td>
                        <td><xsl:value-of select="mayo:Flag"/></td>
                        <td><xsl:value-of select="mayo:ReferenceInterval"/></td>
                    </tr>
                </xsl:for-each>
            </tbody>
        </table>
    </xsl:template>
    
    <!-- Test Results structured template -->
    <xsl:template match="mayo:TestResults">
        <xsl:for-each select="mayo:TestPanel">
            <entry>
                <organizer classCode="BATTERY" moodCode="EVN">
                    <templateId root="2.16.840.1.113883.10.20.22.4.1"/>
                    <id root="{generate-id()}"/>
                    <code code="{mayo:PanelCode}" displayName="{mayo:PanelName}"/>
                    <statusCode code="completed"/>
                    
                    <xsl:for-each select="mayo:Tests/mayo:Test">
                        <component>
                            <xsl:call-template name="create-observation"/>
                        </component>
                    </xsl:for-each>
                </organizer>
            </entry>
        </xsl:for-each>
    </xsl:template>
    
    <!-- Individual observation template -->
    <xsl:template name="create-observation">
        <observation classCode="OBS" moodCode="EVN">
            <templateId root="2.16.840.1.113883.10.20.22.4.2"/>
            <id root="{generate-id()}"/>
            <code code="{mayo:LOINC}" codeSystem="2.16.840.1.113883.6.1" 
                  codeSystemName="LOINC" displayName="{mayo:TestName}"/>
            <statusCode code="completed"/>
            <effectiveTime value="{format-dateTime(xs:dateTime(../../../mayo:OrderDetails/mayo:CollectionDateTime), '[Y0001][M01][D01][H01][m01][s01]')}"/>
            <value xsi:type="PQ" value="{mayo:ResultValue}" unit="{mayo:Units}"
                   xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"/>
            
            <xsl:if test="mayo:Flag != 'NORMAL'">
                <interpretationCode>
                    <xsl:attribute name="code">
                        <xsl:choose>
                            <xsl:when test="mayo:Flag = 'HIGH'">H</xsl:when>
                            <xsl:when test="mayo:Flag = 'LOW'">L</xsl:when>
                            <xsl:otherwise>A</xsl:otherwise>
                        </xsl:choose>
                    </xsl:attribute>
                    <xsl:attribute name="codeSystem">2.16.840.1.113883.5.83</xsl:attribute>
                </interpretationCode>
            </xsl:if>
            
            <referenceRange>
                <observationRange>
                    <text><xsl:value-of select="mayo:ReferenceInterval"/></text>
                </observationRange>
            </referenceRange>
        </observation>
    </xsl:template>
    
</xsl:stylesheet>