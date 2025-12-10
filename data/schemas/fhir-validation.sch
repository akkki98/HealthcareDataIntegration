<?xml version="1.0" encoding="UTF-8"?>
<schema xmlns="http://purl.oclc.org/dsdl/schematron"
        xmlns:fhir="http://hl7.org/fhir">
    
    <title>FHIR Bundle Validation Rules</title>
    
    <ns prefix="fhir" uri="http://hl7.org/fhir"/>
    
    <!-- Pattern for Bundle structure validation -->
    <pattern id="bundle-structure">
        <title>Bundle Structure Validation</title>
        
        <rule context="fhir:Bundle">
            <assert test="fhir:type">
                Bundle must have a type element
            </assert>
            
            <assert test="fhir:type/@value = ('document', 'message', 'transaction', 'batch', 'collection')">
                Bundle type must be one of: document, message, transaction, batch, collection
            </assert>
            
            <assert test="fhir:entry">
                Bundle must contain at least one entry
            </assert>
        </rule>
    </pattern>
    
    <!-- Pattern for Patient resource validation -->
    <pattern id="patient-validation">
        <title>Patient Resource Validation</title>
        
        <rule context="fhir:Patient">
            <assert test="fhir:id">
                Patient resource must have an id
            </assert>
            
            <assert test="fhir:name or fhir:identifier">
                Patient must have either a name or identifier
            </assert>
            
            <assert test="not(fhir:gender) or fhir:gender/@value = ('male', 'female', 'other', 'unknown')">
                If present, gender must be male, female, other, or unknown
            </assert>
        </rule>
    </pattern>
    
    <!-- Pattern for DiagnosticReport validation -->
    <pattern id="diagnostic-report-validation">
        <title>DiagnosticReport Resource Validation</title>
        
        <rule context="fhir:DiagnosticReport">
            <assert test="fhir:id">
                DiagnosticReport must have an id
            </assert>
            
            <assert test="fhir:status">
                DiagnosticReport must have a status
            </assert>
            
            <assert test="fhir:status/@value = ('registered', 'partial', 'preliminary', 'final', 'amended', 'corrected', 'appended', 'cancelled')">
                DiagnosticReport status must be valid FHIR value
            </assert>
            
            <assert test="fhir:code">
                DiagnosticReport must have a code element
            </assert>
            
            <assert test="fhir:subject">
                DiagnosticReport must reference a subject (patient)
            </assert>
        </rule>
    </pattern>
    
    <!-- Pattern for Observation validation -->
    <pattern id="observation-validation">
        <title>Observation Resource Validation</title>
        
        <rule context="fhir:Observation">
            <assert test="fhir:id">
                Observation must have an id
            </assert>
            
            <assert test="fhir:status">
                Observation must have a status
            </assert>
            
            <assert test="fhir:status/@value = ('registered', 'preliminary', 'final', 'amended', 'corrected', 'cancelled')">
                Observation status must be valid FHIR value
            </assert>
            
            <assert test="fhir:code">
                Observation must have a code element
            </assert>
            
            <assert test="fhir:subject">
                Observation must reference a subject (patient)
            </assert>
            
            <assert test="fhir:valueQuantity or fhir:valueString or fhir:valueBoolean or fhir:valueCodeableConcept">
                Observation must have a value element
            </assert>
        </rule>
    </pattern>
    
    <!-- Pattern for CodeableConcept validation -->
    <pattern id="codeable-concept-validation">
        <title>CodeableConcept Validation</title>
        
        <rule context="fhir:CodeableConcept">
            <assert test="fhir:coding or fhir:text">
                CodeableConcept must have either coding or text
            </assert>
        </rule>
        
        <rule context="fhir:Coding">
            <assert test="fhir:code or fhir:display">
                Coding must have either code or display
            </assert>
        </rule>
    </pattern>
    
    <!-- Pattern for Reference validation -->
    <pattern id="reference-validation">
        <title>Reference Validation</title>
        
        <rule context="fhir:Reference">
            <assert test="fhir:reference or fhir:identifier or fhir:display">
                Reference must have reference, identifier, or display
            </assert>
            
            <assert test="not(fhir:reference) or matches(fhir:reference/@value, '^[A-Za-z][A-Za-z0-9]*\/[A-Za-z0-9\-\.]{1,64}$')">
                If present, reference must follow ResourceType/id pattern
            </assert>
        </rule>
    </pattern>
    
    <!-- Pattern for laboratory-specific business rules -->
    <pattern id="lab-business-rules">
        <title>Laboratory Business Rules</title>
        
        <rule context="fhir:Observation[fhir:category/fhir:coding/fhir:code/@value = 'laboratory']">
            <assert test="fhir:code/fhir:coding[fhir:system/@value = 'http://loinc.org']">
                Laboratory observations should use LOINC codes
            </assert>
        </rule>
        
        <rule context="fhir:DiagnosticReport[fhir:category/fhir:coding/fhir:code/@value = 'LAB']">
            <assert test="fhir:result">
                Laboratory DiagnosticReport should reference result observations
            </assert>
        </rule>
        
        <rule context="fhir:Quantity">
            <assert test="fhir:value and fhir:unit">
                Quantity values should have both value and unit
            </assert>
        </rule>
    </pattern>
    
    <!-- Pattern for date consistency -->
    <pattern id="date-consistency">
        <title>Date Consistency Rules</title>
        
        <rule context="fhir:DiagnosticReport">
            <assert test="not(fhir:effectiveDateTime and fhir:issued) or 
                         xs:dateTime(fhir:effectiveDateTime/@value) &lt;= xs:dateTime(fhir:issued/@value)">
                DiagnosticReport effective date should be before or equal to issued date
            </assert>
        </rule>
        
        <rule context="fhir:Observation">
            <assert test="not(fhir:effectiveDateTime) or 
                         xs:dateTime(fhir:effectiveDateTime/@value) &lt;= current-dateTime()">
                Observation effective date cannot be in the future
            </assert>
        </rule>
    </pattern>
    
</schema>