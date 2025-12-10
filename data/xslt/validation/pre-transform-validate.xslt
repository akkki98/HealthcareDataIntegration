<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    
    <xsl:output method="xml" indent="yes"/>
    
    <!-- Pre-transformation validation template -->
    <xsl:template match="/">
        <ValidationReport>
            <Timestamp><xsl:value-of select="'2024-12-10T12:00:00'"/></Timestamp>
            <Source>Pre-Transform Validator</Source>
            
            <Validations>
                <!-- Check for required patient elements -->
                <xsl:call-template name="validate-patient"/>
                
                <!-- Check for test data -->
                <xsl:call-template name="validate-tests"/>
                
                <!-- Check dates -->
                <xsl:call-template name="validate-dates"/>
            </Validations>
            
            <Summary>
                <xsl:variable name="error-count" select="count(//Error)"/>
                <xsl:variable name="warning-count" select="count(//Warning)"/>
                <Status>
                    <xsl:choose>
                        <xsl:when test="$error-count > 0">FAIL</xsl:when>
                        <xsl:otherwise>PASS</xsl:otherwise>
                    </xsl:choose>
                </Status>
                <ErrorCount><xsl:value-of select="$error-count"/></ErrorCount>
                <WarningCount><xsl:value-of select="$warning-count"/></WarningCount>
            </Summary>
        </ValidationReport>
    </xsl:template>
    
    <xsl:template name="validate-patient">
        <PatientValidation>
            <xsl:choose>
                <xsl:when test="not(//PatientID) and not(//MRN) and not(//PatientIdentifier)">
                    <Error>Patient identifier is missing</Error>
                </xsl:when>
                <xsl:otherwise>
                    <Info>Patient identifier found</Info>
                </xsl:otherwise>
            </xsl:choose>
            
            <xsl:if test="not(//FirstName) and not(//Given)">
                <Warning>Patient first name is missing</Warning>
            </xsl:if>
            
            <xsl:if test="not(//LastName) and not(//Family)">
                <Warning>Patient last name is missing</Warning>
            </xsl:if>
            
            <xsl:if test="not(//DateOfBirth) and not(//DOB) and not(//BirthDate)">
                <Warning>Patient date of birth is missing</Warning>
            </xsl:if>
        </PatientValidation>
    </xsl:template>
    
    <xsl:template name="validate-tests">
        <TestValidation>
            <xsl:choose>
                <xsl:when test="not(//Test) and not(//Panel) and not(//TestPanel)">
                    <Error>No test results found in document</Error>
                </xsl:when>
                <xsl:otherwise>
                    <Info>Test results found</Info>
                </xsl:otherwise>
            </xsl:choose>
        </TestValidation>
    </xsl:template>
    
    <xsl:template name="validate-dates">
        <DateValidation>
            <xsl:if test="not(//CollectionDate) and not(//TestDate) and not(//SpecimenCollectionDate)">
                <Warning>Collection date is missing</Warning>
            </xsl:if>
        </DateValidation>
    </xsl:template>
    
</xsl:stylesheet>
