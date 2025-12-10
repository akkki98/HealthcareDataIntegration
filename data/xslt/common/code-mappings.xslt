<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    
    <xsl:output method="xml" indent="yes"/>
    
    <!-- Code mapping templates for standardization -->
    
    <!-- Map lab test codes to LOINC -->
    <xsl:template name="map-to-loinc">
        <xsl:param name="test-code"/>
        <xsl:choose>
            <xsl:when test="$test-code='CBC'">57021-8</xsl:when>
            <xsl:when test="$test-code='WBC'">6690-2</xsl:when>
            <xsl:when test="$test-code='RBC'">789-8</xsl:when>
            <xsl:when test="$test-code='Hemoglobin' or $test-code='HGB'">718-7</xsl:when>
            <xsl:when test="$test-code='Hematocrit' or $test-code='HCT'">4544-3</xsl:when>
            <xsl:when test="$test-code='Platelets' or $test-code='PLT'">777-3</xsl:when>
            <xsl:when test="$test-code='CHOL'">2093-3</xsl:when>
            <xsl:when test="$test-code='HDL'">2085-9</xsl:when>
            <xsl:when test="$test-code='LDL'">2089-1</xsl:when>
            <xsl:when test="$test-code='TRIG'">2571-8</xsl:when>
            <xsl:when test="$test-code='TSH'">3016-3</xsl:when>
            <xsl:when test="$test-code='T4-FREE'">3024-7</xsl:when>
            <xsl:when test="$test-code='T3-FREE'">3026-2</xsl:when>
            <xsl:otherwise>
                <xsl:value-of select="$test-code"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    
    <!-- Map observation status -->
    <xsl:template name="map-observation-status">
        <xsl:param name="status"/>
        <xsl:choose>
            <xsl:when test="$status='Normal' or $status='N' or $status='NORMAL'">normal</xsl:when>
            <xsl:when test="$status='Abnormal' or $status='A'">abnormal</xsl:when>
            <xsl:when test="$status='Critical' or $status='C'">critical</xsl:when>
            <xsl:when test="$status='High' or $status='H'">high</xsl:when>
            <xsl:when test="$status='Low' or $status='L'">low</xsl:when>
            <xsl:when test="$status='Preliminary' or $status='P'">preliminary</xsl:when>
            <xsl:when test="$status='Final' or $status='F'">final</xsl:when>
            <xsl:otherwise>normal</xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    
    <!-- Map gender codes -->
    <xsl:template name="map-gender">
        <xsl:param name="gender"/>
        <xsl:choose>
            <xsl:when test="$gender='M' or $gender='Male' or $gender='male' or $gender='MALE'">male</xsl:when>
            <xsl:when test="$gender='F' or $gender='Female' or $gender='female' or $gender='FEMALE'">female</xsl:when>
            <xsl:when test="$gender='O' or $gender='Other'">other</xsl:when>
            <xsl:when test="$gender='U' or $gender='Unknown'">unknown</xsl:when>
            <xsl:otherwise>unknown</xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    
    <!-- Map marital status -->
    <xsl:template name="map-marital-status">
        <xsl:param name="status"/>
        <xsl:choose>
            <xsl:when test="$status='Married' or $status='M'">M</xsl:when>
            <xsl:when test="$status='Single' or $status='S'">S</xsl:when>
            <xsl:when test="$status='Divorced' or $status='D'">D</xsl:when>
            <xsl:when test="$status='Widowed' or $status='W'">W</xsl:when>
            <xsl:otherwise>U</xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    
    <!-- Map priority codes -->
    <xsl:template name="map-priority">
        <xsl:param name="priority"/>
        <xsl:choose>
            <xsl:when test="$priority='Routine' or $priority='R'">routine</xsl:when>
            <xsl:when test="$priority='Urgent' or $priority='U'">urgent</xsl:when>
            <xsl:when test="$priority='STAT' or $priority='S'">stat</xsl:when>
            <xsl:when test="$priority='ASAP' or $priority='A'">asap</xsl:when>
            <xsl:otherwise>routine</xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    
    <!-- Map units of measure to UCUM -->
    <xsl:template name="map-to-ucum">
        <xsl:param name="unit"/>
        <xsl:choose>
            <xsl:when test="$unit='mg/dL'">mg/dL</xsl:when>
            <xsl:when test="$unit='g/dL'">g/dL</xsl:when>
            <xsl:when test="$unit='K/uL'">/uL</xsl:when>
            <xsl:when test="$unit='M/uL'">/uL</xsl:when>
            <xsl:when test="$unit='%'">%</xsl:when>
            <xsl:when test="$unit='mIU/L'">[iU]/L</xsl:when>
            <xsl:when test="$unit='ng/dL'">ng/dL</xsl:when>
            <xsl:when test="$unit='pg/mL'">pg/mL</xsl:when>
            <xsl:otherwise>
                <xsl:value-of select="$unit"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    
</xsl:stylesheet>
