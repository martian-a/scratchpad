<?xml version="1.0" encoding="UTF-8"?>
<p:declare-step
    xmlns:c="http://www.w3.org/ns/xproc-step"
    xmlns:m="http://xylarium.org/ns/xml/documentation"
    xmlns:p="http://www.w3.org/ns/xproc"      
    xmlns:xs="http://www.w3.org/2001/XMLSchema"  
    xmlns:u="http://xylarium.org/ns/xproc/steps/utils"   
    name="karaoke-text2xml"
    type="u:karaoke-text2xml"
    version="3.1">
    
    <p:documentation>
    	<m:document>
    		<m:title>Karaoke Text to XML</m:title>
    		<m:desc>Creates an XML file from the text copied from a PDF karaoke song list.</m:desc>
    		<m:contributors>
    			<m:original-author>Sheila Thomson</m:original-author>
    		</m:contributors>
    		<m:note>As far as I know, this only works for song lists published by The Old School Yard in Borough, London.</m:note>
    		<m:history created="2025-08-03" />
    	</m:document>
    </p:documentation>
	
	<p:import href="fix_up.xpl" />
    
	<p:documentation>
		<m:component>
			<m:desc>A file containing a copy of the text in a song list PDF published by The Old Schol Yard.</m:desc>
			<m:note>
				<m:ol>
					<m:ingress>To get the text:</m:ingress>
					<m:li>Open the song list PDF</m:li>
					<m:li>Skip to the end of the document (to make sure it's fully loaded)</m:li>
					<m:li>Select All</m:li>
					<m:li>Copy</m:li>
					<m:li>Paste into a text file</m:li>
					<m:li>Save the text file</m:li>
				</m:ol>
			</m:note>
		</m:component>
	</p:documentation>
    <p:input port="source" sequence="false" primary="true" content-types="text" />
		
	<p:documentation>
		<m:component>
			<m:desc>An XML document (optional).</m:desc>
			<m:note>See documentation in step for more detail.</m:note>
		</m:component>
	</p:documentation>
	<p:input port="bug-fixes" sequence="true" content-types="xml" />				
		
	<p:documentation>
		<m:component>
			<m:desc>An iXML grammar for parsing a karaoke song list.</m:desc>
		</m:component>
	</p:documentation>
	<p:input port="grammar" sequence="false" content-types="text">
		<p:document href="../../schemas/karaoke_song_list.ixml" />
	</p:input>		
		
		
	<p:documentation>
		<m:component>The source data serialised as XML.</m:component>
	</p:documentation>
    <p:output port="result" primary="true" sequence="false" pipe="result@validate-other" />   
	
	
	<p:documentation>
		<m:component>Set to true to create additional outputs for debugging (default: false).</m:component>
	</p:documentation>
	<p:option name="max-iterations" select="3" as="xs:integer" />
	
	
	<p:documentation>
		<m:component>Set to true to create additional outputs for debugging (default: false).</m:component>
	</p:documentation>
	<p:option name="debug" select="false()" as="xs:boolean" static="true" />	

	
	<p:documentation>
		<m:component>Set to true to create additional outputs for debugging (default: false).</m:component>
	</p:documentation>
	<p:option name="debug-base-dir" select="string-join((
		tokenize(static-base-uri(), '/')[not(position() = last())], 
			'debug'
		), '/')" as="xs:anyURI" />	
	
	<p:variable name="debug-dir" select="string-join(($debug-base-dir, tokenize(static-base-uri(), '/')[position() = last()]), '/')" />

	<p:sink use-when="$debug" />
	
	<p:store href="{$debug-dir}/fix_list.xml" use-when="$debug">
		<p:with-input port="source" pipe="bug-fixes@karaoke-text2xml" />
	</p:store>

	<p:sink use-when="$debug" />
	
	<p:store href="{$debug-dir}/source.txt" use-when="$debug">
		<p:with-input port="source" pipe="source@karaoke-text2xml" />
	</p:store>
	
	<u:karaoke-fix-up>
		<p:with-input port="bug-fixes" pipe="bug-fixes@karaoke-text2xml" />	
		<p:with-option name="debug-base-dir" select="$debug-dir" as="xs:anyURI" />
		<p:with-option name="max-iterations" select="$max-iterations" as="xs:integer" />
	</u:karaoke-fix-up>
	
	<p:store href="{$debug-dir}/karaoke_fix-up.result.txt" use-when="$debug" />
	
	<p:documentation>
		<m:component>Convert the song list from text to XML.</m:component>
	</p:documentation>
	<p:invisible-xml>
		<p:with-input port="grammar" pipe="grammar@karaoke-text2xml" />
	</p:invisible-xml>
	
	<p:store href="{$debug-dir}/karaoke.ixml_result.xml" use-when="$debug" />
		
	<p:xslt>
		<p:with-input port="stylesheet" href="../../xsl/split_artists.xsl" />
	</p:xslt>	

	<p:store href="{$debug-dir}/karaoke.artists_split.xml" use-when="$debug" />
		
	<p:xslt>
		<p:with-input port="stylesheet" href="../../xsl/deduplicate_groups.xsl" />
	</p:xslt>
	
	<p:store href="{$debug-dir}/karaoke.groups_deduplicated.xml" use-when="$debug" />
	
	<p:validate-with-relax-ng assert-valid="true" name="validate-structure">
		<p:with-input port="schema" href="../../schemas/karaoke_song_list.rnc" />
	</p:validate-with-relax-ng>
	
	<p:sink use-when="$debug" />
	
	<p:store href="{$debug-dir}/reports/structure.xml" use-when="$debug">
		<p:with-input port="source" pipe="report@validate-structure" />
	</p:store>	
	
	<p:sink use-when="$debug" />
	
	<p:identity use-when="$debug">
		<p:with-input port="source" pipe="result@validate-structure" />
	</p:identity>
	
	<p:validate-with-schematron assert-valid="true" report-format="xvrl" name="validate-other">
		<p:with-input port="schema" href="../../schemas/karaoke_song_list.sch" />
	</p:validate-with-schematron>
	
	<p:store href="{$debug-dir}/reports/other.xml" use-when="$debug">
		<p:with-input port="source" pipe="report@validate-other" />
	</p:store>	
	
</p:declare-step>