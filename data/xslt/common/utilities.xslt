<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    
    <xsl:output method="xml" indent="yes" encoding="UTF-8"/>
    
    <!-- Common utility functions and templates -->
    
    <!-- Format date from ISO to HL7 format -->
    <xsl:template name="format-hl7-date">
        <xsl:param name="date"/>
        <xsl:value-of select="translate($date, '-T:', '')"/>
    </xsl:template>
    
    <!-- Format phone number -->
    <xsl:template name="format-phone">
        <xsl:param name="phone"/>
        <xsl:value-of select="translate($phone, '()-. ', '')"/>
    </xsl:template>
    
    <!-- Generate unique ID -->
    <xsl:template name="generate-id">
        <xsl:param name="prefix"/>
        <xsl:value-of select="concat($prefix, '-', generate-id())"/>
    </xsl:template>
    
    <!-- Normalize gender codes -->
    <xsl:template name="normalize-gender">
        <xsl:param name="gender"/>
        <xsl:choose>
            <xsl:when test="$gender='M' or $gender='Male' or $gender='male'">M</xsl:when>
            <xsl:when test="$gender='F' or $gender='Female' or $gender='female'">F</xsl:when>
            <xsl:otherwise>U</xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    
    <!-- Convert status codes -->
    <xsl:template name="map-status">
        <xsl:param name="status"/>
        <xsl:choose>
            <xsl:when test="$status='Normal'">N</xsl:when>
            <xsl:when test="$status='Abnormal'">A</xsl:when>
            <xsl:when test="$status='Critical'">C</xsl:when>
            <xsl:when test="$status='High'">H</xsl:when>
            <xsl:when test="$status='Low'">L</xsl:when>
            <xsl:otherwise>N</xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    
    <!-- Escape special characters -->
    <xsl:template name="escape-xml">
        <xsl:param name="text"/>
        <xsl:value-of select="translate($text, '&lt;&gt;&amp;', '')"/>
    </xsl:template>
    
    <!-- Format name to proper case -->
    <xsl:template name="proper-case">
        <xsl:param name="text"/>
        <xsl:value-of select="concat(
            translate(substring($text, 1, 1), 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'),
            translate(substring($text, 2), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz')
        )"/>
    </xsl:template>
    
    <!-- Safe copy of element if exists -->
    <xsl:template name="safe-copy">
        <xsl:param name="element"/>
        <xsl:param name="default"/>
        <xsl:choose>
            <xsl:when test="$element">
                <xsl:value-of select="$element"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:value-of select="$default"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    
</xsl:stylesheet>
