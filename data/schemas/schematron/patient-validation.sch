<?xml version="1.0" encoding="UTF-8"?>
<schema xmlns="http://purl.oclc.org/dsdl/schematron"
        xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    
    <title>Patient Data Validation Rules</title>
    
    <ns prefix="fhir" uri="http://hl7.org/fhir"/>
    
    <!-- Patient Identification Rules -->
    <pattern>
        <title>Patient Identification</title>
        <rule context="//Patient">
            <assert test="id or identifier">
                Patient must have either an id or identifier
            </assert>
            <assert test="name">
                Patient must have a name
            </assert>
        </rule>
    </pattern>
    
    <!-- Patient Name Rules -->
    <pattern>
        <title>Patient Name Validation</title>
        <rule context="//Patient/name">
            <assert test="family or given">
                Patient name must have either family or given name
            </assert>
            <assert test="string-length(family) > 0">
                Family name must not be empty
            </assert>
        </rule>
    </pattern>
    
    <!-- Patient Demographics Rules -->
    <pattern>
        <title>Patient Demographics</title>
        <rule context="//Patient">
            <assert test="gender">
                Patient must have a gender specified
            </assert>
            <assert test="gender = 'male' or gender = 'female' or gender = 'other' or gender = 'unknown'">
                Gender must be one of: male, female, other, unknown
            </assert>
            <assert test="birthDate">
                Patient must have a birth date
            </assert>
        </rule>
    </pattern>
    
    <!-- Birth Date Validation -->
    <pattern>
        <title>Birth Date Validation</title>
        <rule context="//Patient/birthDate">
            <assert test="string-length(.) = 10">
                Birth date must be in YYYY-MM-DD format
            </assert>
            <assert test="number(substring(., 1, 4)) &gt; 1900 and number(substring(., 1, 4)) &lt; 2025">
                Birth year must be between 1900 and 2025
            </assert>
        </rule>
    </pattern>
    
    <!-- Contact Information Rules -->
    <pattern>
        <title>Contact Information</title>
        <rule context="//Patient/telecom">
            <assert test="system and value">
                Contact point must have both system and value
            </assert>
            <assert test="system = 'phone' or system = 'email' or system = 'fax'">
                Contact system must be phone, email, or fax
            </assert>
        </rule>
    </pattern>
    
    <!-- Address Validation -->
    <pattern>
        <title>Address Validation</title>
        <rule context="//Patient/address">
            <assert test="city or postalCode">
                Address must have at least city or postal code
            </assert>
            <assert test="not(postalCode) or string-length(postalCode) >= 5">
                Postal code must be at least 5 characters
            </assert>
        </rule>
    </pattern>
    
    <!-- Identifier Validation -->
    <pattern>
        <title>Identifier Validation</title>
        <rule context="//Patient/identifier">
            <assert test="value">
                Identifier must have a value
            </assert>
            <assert test="string-length(value) > 0">
                Identifier value must not be empty
            </assert>
        </rule>
    </pattern>
    
</schema>
