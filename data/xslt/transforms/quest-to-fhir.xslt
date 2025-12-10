<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:quest="http://quest.com/lab/v1"
    xmlns="http://hl7.org/fhir"
    exclude-result-prefixes="quest">
    
    <xsl:output method="xml" indent="yes" encoding="UTF-8"/>
    
    <!-- Root template -->
    <xsl:template match="/quest:QuestLabReport">
        <Bundle xmlns="http://hl7.org/fhir">
            <type value="transaction"/>
            <timestamp>
                <xsl:attribute name="value">
                    <xsl:value-of select="quest:ReportHeader/quest:ReportDate"/>
                </xsl:attribute>
            </timestamp>
            
            <!-- Patient Resource -->
            <entry>
                <fullUrl value="urn:uuid:patient-{quest:Patient/quest:PatientID}"/>
                <resource>
                    <xsl:call-template name="create-patient"/>
                </resource>
                <request>
                    <method value="POST"/>
                    <url value="Patient"/>
                </request>
            </entry>
            
            <!-- Observation Resources -->
            <xsl:apply-templates select="quest:Tests/quest:Test"/>
        </Bundle>
    </xsl:template>
    
    <!-- Patient template -->
    <xsl:template name="create-patient">
        <Patient xmlns="http://hl7.org/fhir">
            <id value="{quest:Patient/quest:PatientID}"/>
            <identifier>
                <system value="http://hospital.org/patient-id"/>
                <value value="{quest:Patient/quest:PatientID}"/>
            </identifier>
            <identifier>
                <system value="http://hl7.org/fhir/sid/us-ssn"/>
                <value value="{quest:Patient/quest:SSN}"/>
            </identifier>
            <name>
                <use value="official"/>
                <family value="{quest:Patient/quest:LastName}"/>
                <given value="{quest:Patient/quest:FirstName}"/>
            </name>
            <gender value="{translate(quest:Patient/quest:Gender, 'MF', 'mf')}"/>
            <birthDate value="{quest:Patient/quest:DateOfBirth}"/>
            <address>
                <use value="home"/>
                <line value="{quest:Patient/quest:Address/quest:Street}"/>
                <city value="{quest:Patient/quest:Address/quest:City}"/>
                <state value="{quest:Patient/quest:Address/quest:State}"/>
                <postalCode value="{quest:Patient/quest:Address/quest:ZipCode}"/>
            </address>
        </Patient>
    </xsl:template>
    
    <!-- Test template -->
    <xsl:template match="quest:Test">
        <xsl:variable name="testCode" select="quest:TestCode"/>
        
        <xsl:for-each select="quest:Results/quest:Result">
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
                                <code value="{quest:Component}"/>
                                <display value="{quest:Component}"/>
                            </coding>
                            <text value="{quest:Component}"/>
                        </code>
                        <subject>
                            <reference value="Patient/{/quest:QuestLabReport/quest:Patient/quest:PatientID}"/>
                        </subject>
                        <effectiveDateTime value="{../../quest:CollectionDate}"/>
                        <valueQuantity>
                            <value value="{quest:Value}"/>
                            <unit value="{quest:Unit}"/>
                            <system value="http://unitsofmeasure.org"/>
                            <code value="{quest:Unit}"/>
                        </valueQuantity>
                        <interpretation>
                            <coding>
                                <system value="http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation"/>
                                <code value="N"/>
                                <display value="{quest:Status}"/>
                            </coding>
                        </interpretation>
                        <referenceRange>
                            <text value="{quest:ReferenceRange}"/>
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
