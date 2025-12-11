<?xml version="1.0" encoding="UTF-8"?>
<sch:schema 
	xmlns:sch="http://purl.oclc.org/dsdl/schematron" 	
    xmlns:sqf="http://www.schematron-quickfix.com/validator/process"
    queryBinding="xslt2">
	
    <sch:pattern>
        
    	<sch:rule context="/song-list/group/artists">
    		
            <sch:report test="self::artists[normalize-space(.) = '']">Artists name is missing.</sch:report>
    		
        </sch:rule>
    	
    	
    	<sch:rule context="/song-list/group/songs/song">
    		
    		<sch:assert test="self::song/normalize-space(@code) != ''">Song code is missing.</sch:assert>    		
    		<sch:report test="self::song[@multiplex][@multiplex/normalize-space(.) != 'true']">Unexpected Multiplex value: <sch:value-of select="@multiplex" /></sch:report>
    		
    	</sch:rule>
    	
    </sch:pattern>
	
</sch:schema>