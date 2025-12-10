<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    
    <xsl:output method="xml" indent="yes"/>
    
    <!-- Date manipulation functions -->
    
    <!-- Convert ISO date to HL7 format (YYYYMMDDHHMMSS) -->
    <xsl:template name="iso-to-hl7-datetime">
        <xsl:param name="iso-date"/>
        <xsl:variable name="clean-date" select="translate($iso-date, '-T:Z', '')"/>
        <xsl:value-of select="substring($clean-date, 1, 14)"/>
    </xsl:template>
    
    <!-- Convert ISO date to HL7 date only (YYYYMMDD) -->
    <xsl:template name="iso-to-hl7-date">
        <xsl:param name="iso-date"/>
        <xsl:value-of select="translate(substring($iso-date, 1, 10), '-', '')"/>
    </xsl:template>
    
    <!-- Extract year from ISO date -->
    <xsl:template name="extract-year">
        <xsl:param name="date"/>
        <xsl:value-of select="substring($date, 1, 4)"/>
    </xsl:template>
    
    <!-- Extract month from ISO date -->
    <xsl:template name="extract-month">
        <xsl:param name="date"/>
        <xsl:value-of select="substring($date, 6, 2)"/>
    </xsl:template>
    
    <!-- Extract day from ISO date -->
    <xsl:template name="extract-day">
        <xsl:param name="date"/>
        <xsl:value-of select="substring($date, 9, 2)"/>
    </xsl:template>
    
    <!-- Calculate age from birth date -->
    <xsl:template name="calculate-age">
        <xsl:param name="birth-date"/>
        <xsl:param name="current-date"/>
        <xsl:variable name="birth-year" select="substring($birth-date, 1, 4)"/>
        <xsl:variable name="current-year" select="substring($current-date, 1, 4)"/>
        <xsl:value-of select="$current-year - $birth-year"/>
    </xsl:template>
    
    <!-- Format timestamp for display -->
    <xsl:template name="format-timestamp">
        <xsl:param name="timestamp"/>
        <xsl:value-of select="concat(
            substring($timestamp, 1, 4), '-',
            substring($timestamp, 6, 2), '-',
            substring($timestamp, 9, 2), ' ',
            substring($timestamp, 12, 2), ':',
            substring($timestamp, 15, 2)
        )"/>
    </xsl:template>
    
    <!-- Get current date/time placeholder -->
    <xsl:template name="get-current-datetime">
        <!-- In XSLT 1.0, current date/time is not directly available -->
        <!-- This would need extension functions or be passed as parameter -->
        <xsl:value-of select="'20241210120000'"/>
    </xsl:template>
    
    <!-- Validate date format -->
    <xsl:template name="is-valid-date">
        <xsl:param name="date"/>
        <xsl:choose>
            <xsl:when test="string-length($date) = 10 and substring($date, 5, 1) = '-' and substring($date, 8, 1) = '-'">
                <xsl:value-of select="'true'"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:value-of select="'false'"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    
</xsl:stylesheet>
