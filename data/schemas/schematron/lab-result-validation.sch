<?xml version="1.0" encoding="UTF-8"?>
<schema xmlns="http://purl.oclc.org/dsdl/schematron">
    
    <title>Lab Result Validation Rules</title>
    
    <ns prefix="fhir" uri="http://hl7.org/fhir"/>
    
    <!-- Observation Status Rules -->
    <pattern>
        <title>Observation Status</title>
        <rule context="//Observation">
            <assert test="status">
                Observation must have a status
            </assert>
            <assert test="status = 'registered' or status = 'preliminary' or status = 'final' or status = 'amended' or status = 'corrected' or status = 'cancelled'">
                Status must be a valid observation status
            </assert>
        </rule>
    </pattern>
    
    <!-- Observation Code Rules -->
    <pattern>
        <title>Observation Code</title>
        <rule context="//Observation">
            <assert test="code">
                Observation must have a code
            </assert>
            <assert test="code/coding or code/text">
                Observation code must have either coding or text
            </assert>
        </rule>
    </pattern>
    
    <!-- Value Validation -->
    <pattern>
        <title>Observation Value</title>
        <rule context="//Observation/valueQuantity">
            <assert test="value">
                Quantity must have a value
            </assert>
            <assert test="number(value) = number(value)">
                Value must be numeric
            </assert>
            <assert test="unit">
                Quantity must have a unit
            </assert>
        </rule>
    </pattern>
    
    <!-- Reference Range Rules -->
    <pattern>
        <title>Reference Range</title>
        <rule context="//Observation/referenceRange">
            <assert test="low or high or text">
                Reference range must have low, high, or text
            </assert>
        </rule>
    </pattern>
    
    <!-- Subject Reference -->
    <pattern>
        <title>Subject Reference</title>
        <rule context="//Observation">
            <assert test="subject">
                Observation should have a subject (patient reference)
            </assert>
        </rule>
    </pattern>
    
    <!-- Effective Date/Time -->
    <pattern>
        <title>Effective Date Time</title>
        <rule context="//Observation">
            <assert test="effectiveDateTime or effectivePeriod">
                Observation should have effective date/time or period
            </assert>
        </rule>
    </pattern>
    
    <!-- Critical Results -->
    <pattern>
        <title>Critical Results Flagging</title>
        <rule context="//Observation[interpretation/coding/code = 'C' or interpretation/coding/code = 'critical']">
            <assert test="note">
                Critical results should have a note explaining the finding
            </assert>
        </rule>
    </pattern>
    
    <!-- Lab Category -->
    <pattern>
        <title>Laboratory Category</title>
        <rule context="//Observation">
            <assert test="category">
                Observation should have a category
            </assert>
            <assert test="category/coding/code = 'laboratory'">
                Category should indicate this is a laboratory observation
            </assert>
        </rule>
    </pattern>
    
</schema>
