<?xml version="1.0" encoding="UTF-8"?>
<schema xmlns="http://purl.oclc.org/dsdl/schematron"
        xmlns:quest="http://quest.com/lab/results">
    
    <title>Quest Diagnostics Lab Results Validation</title>
    
    <ns prefix="quest" uri="http://quest.com/lab/results"/>
    
    <!-- Pattern for basic structure validation -->
    <pattern id="basic-structure">
        <title>Basic Structure Validation</title>
        
        <rule context="quest:LabResult">
            <assert test="quest:ResultId">
                Lab result must have a Result ID
            </assert>
            
            <assert test="quest:PatientId">
                Lab result must have a Patient ID
            </assert>
            
            <assert test="quest:Patient">
                Lab result must include patient information
            </assert>
            
            <assert test="quest:CollectionDate">
                Lab result must have a collection date
            </assert>
            
            <assert test="quest:TestResults/quest:Test">
                Lab result must contain at least one test result
            </assert>
        </rule>
    </pattern>
    
    <!-- Pattern for patient data validation -->
    <pattern id="patient-validation">
        <title>Patient Data Validation</title>
        
        <rule context="quest:Patient">
            <assert test="quest:FirstName and normalize-space(quest:FirstName) != ''">
                Patient must have a first name
            </assert>
            
            <assert test="quest:LastName and normalize-space(quest:LastName) != ''">
                Patient must have a last name
            </assert>
            
            <assert test="quest:DateOfBirth">
                Patient must have a date of birth
            </assert>
            
            <assert test="quest:Gender and quest:Gender = ('M', 'F', 'U')">
                Patient gender must be M, F, or U
            </assert>
        </rule>
    </pattern>
    
    <!-- Pattern for date validation -->
    <pattern id="date-validation">
        <title>Date Validation</title>
        
        <rule context="quest:LabResult">
            <assert test="xs:dateTime(quest:CollectionDate) &lt;= xs:dateTime(quest:ReportDate)">
                Collection date must be before or equal to report date
            </assert>
            
            <assert test="xs:dateTime(quest:CollectionDate) &gt;= xs:dateTime('1900-01-01T00:00:00Z')">
                Collection date must be after 1900
            </assert>
            
            <assert test="xs:dateTime(quest:CollectionDate) &lt;= current-dateTime()">
                Collection date cannot be in the future
            </assert>
        </rule>
        
        <rule context="quest:Patient">
            <assert test="xs:date(quest:DateOfBirth) &lt;= current-date()">
                Patient date of birth cannot be in the future
            </assert>
            
            <assert test="xs:date(quest:DateOfBirth) &gt;= xs:date('1900-01-01')">
                Patient date of birth must be after 1900
            </assert>
        </rule>
    </pattern>
    
    <!-- Pattern for test result validation -->
    <pattern id="test-validation">
        <title>Test Result Validation</title>
        
        <rule context="quest:Test">
            <assert test="quest:TestName and normalize-space(quest:TestName) != ''">
                Each test must have a test name
            </assert>
            
            <assert test="quest:Value and normalize-space(quest:Value) != ''">
                Each test must have a result value
            </assert>
            
            <assert test="quest:Status and quest:Status = ('Final', 'Preliminary', 'Corrected', 'Cancelled')">
                Test status must be Final, Preliminary, Corrected, or Cancelled
            </assert>
            
            <assert test="not(quest:Flag) or quest:Flag = ('N', 'H', 'L', 'A')">
                If present, flag must be N (Normal), H (High), L (Low), or A (Abnormal)
            </assert>
        </rule>
    </pattern>
    
    <!-- Pattern for LOINC code validation -->
    <pattern id="loinc-validation">
        <title>LOINC Code Validation</title>
        
        <rule context="quest:Test[quest:LoincCode]">
            <assert test="matches(quest:LoincCode, '^[0-9]+-[0-9]$')">
                LOINC code must follow the pattern: digits-digit (e.g., 718-7)
            </assert>
        </rule>
    </pattern>
    
    <!-- Pattern for reference range validation -->
    <pattern id="reference-range-validation">
        <title>Reference Range Validation</title>
        
        <rule context="quest:ReferenceRange">
            <assert test="quest:Low or quest:High or quest:Text">
                Reference range must have either low/high values or text description
            </assert>
            
            <assert test="not(quest:Low and quest:High) or number(quest:Low) &lt;= number(quest:High)">
                If both low and high values are present, low must be less than or equal to high
            </assert>
        </rule>
    </pattern>
    
    <!-- Pattern for business rules -->
    <pattern id="business-rules">
        <title>Business Rules Validation</title>
        
        <rule context="quest:LabResult">
            <assert test="count(quest:TestResults/quest:Test) &lt;= 50">
                A single lab result should not contain more than 50 individual tests
            </assert>
        </rule>
        
        <rule context="quest:Test[quest:TestName = 'Hemoglobin']">
            <assert test="quest:Units = 'g/dL' or quest:Units = 'g/L'">
                Hemoglobin results must be reported in g/dL or g/L
            </assert>
        </rule>
        
        <rule context="quest:Test[quest:TestName = 'White Blood Cell Count']">
            <assert test="quest:Units = 'K/uL' or quest:Units = '10*9/L'">
                White Blood Cell Count must be reported in K/uL or 10*9/L
            </assert>
        </rule>
    </pattern>
    
</schema>