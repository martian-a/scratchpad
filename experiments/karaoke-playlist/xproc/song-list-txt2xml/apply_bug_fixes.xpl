<?xml version="1.0" encoding="UTF-8"?>
<p:declare-step
    xmlns:c="http://www.w3.org/ns/xproc-step"
    xmlns:m="http://xylarium.org/ns/xml/documentation"
    xmlns:p="http://www.w3.org/ns/xproc"      
    xmlns:xs="http://www.w3.org/2001/XMLSchema"  
    xmlns:u="http://xylarium.org/ns/xproc/steps/utils"   
    name="apply-bug-fixes"
    type="u:apply-bug-fixes"
    version="3.1">
    
    <p:documentation>
    	<m:document>
    		<m:title>Apply Bug Fixes</m:title>
    		<m:desc>For Karaoke Text to Spotify Playlist</m:desc>
    		<m:contributors>
    			<m:original-author>Sheila Thomson</m:original-author>
    		</m:contributors>
    		<m:history created="2025-08-03" />
    	</m:document>
    </p:documentation>
    
	<p:documentation>
		<m:component>A text file.</m:component>
	</p:documentation>
    <p:input port="source" sequence="false" primary="true" content-types="text" />
	
	<p:documentation>
		<m:component>
			<m:desc>An XML document (optional).</m:desc>
			<m:note>
				<m:p>Expected format:</m:p>
				<m:code-block>
					<bug-fixes>
						<sequence>
							<part>- Take A Chance On</part>
							<part>Me -</part>
						</sequence>
						<sequence>
							<part>I'm Bored</part>
							<part>\(Clean\)</part>
							<part>ME05605</part>
						</sequence>
						<sequence>
							<part>And Colby</part>
							<part>O'donis</part>
						</sequence>
					</bug-fixes>
				</m:code-block>
				<m:p>Each part in a sequence is expected to be delimited by a new line in the source.  <m:code>u:apply-bug-fixes</m:code> joins the parts back together by replacing the new lines with a space.</m:p>
			</m:note>
		</m:component>
	</p:documentation>
	<p:input port="bug-fixes" sequence="true" content-types="xml" />
		
		
	<p:documentation>
		<m:component>The source data serialised as XML.</m:component>
	</p:documentation>
    <p:output port="result" primary="true" sequence="false" />
	
	<p:documentation>
		<m:component>The position of the /bug-fixes/sequence to apply.</m:component>
	</p:documentation>
	<p:option name="position" select="1" as="xs:integer" />	
	
	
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
	
	<p:variable name="debug-dir" select="string-join(($debug-base-dir, tokenize(static-base-uri(), '/')[position() = last()], $position), '/')" />
	
	<p:store href="{$debug-dir}/source.txt" use-when="$debug">
		<p:with-input port="source" pipe="source@apply-bug-fixes" />
	</p:store>
	
	<p:sink />
	
	<p:store href="{$debug-dir}/fix_list.xml" use-when="$debug">
		<p:with-input port="source" pipe="bug-fixes@apply-bug-fixes" />
	</p:store>
	
	<p:sink use-when="$debug" />

	<p:identity>
		<p:with-input port="source" pipe="bug-fixes@apply-bug-fixes" />
	</p:identity>

	<p:choose>
		<p:when test="not(/bug-fixes/sequence)">
			
			<p:identity message="No bug-fixes to apply (debug: {$debug})">
				<p:with-input pipe="source@apply-bug-fixes" />
			</p:identity>
			
		</p:when>
		<p:when test="count(/bug-fixes/sequence[position() = $position]) = 0">
			
			<p:identity message="No more bug-fixes to apply (debug: {$debug})">
				<p:with-input pipe="source@apply-bug-fixes" />
			</p:identity>
			
		</p:when>
		<p:otherwise>
			
			<p:variable name="bug-fix-to-apply" select="/bug-fixes/sequence[position() = $position]" as="element()" />
			<p:variable name="find" select="/*/concat('(', string-join($bug-fix-to-apply/self::sequence/part, ')\n('), ')')" as="xs:string" />
			<p:variable name="replace" select="/*/string-join(/$bug-fix-to-apply/self::sequence/part/concat('$', position()),' ')" as="xs:string" />
			
			<p:identity>
				<p:with-input pipe="source@apply-bug-fixes" />
			</p:identity>
			
			<p:if test="matches(., $find)">
				<p:text-replace message="Found and fixing: {$find}">
					<p:with-option name="pattern" select="$find" />
					<p:with-option name="replacement" select="$replace" />
				</p:text-replace>
			</p:if>

			<u:apply-bug-fixes>
				<p:with-input port="bug-fixes" pipe="bug-fixes@apply-bug-fixes" />
				<p:with-option name="position" select="$position + 1" as="xs:integer" />
				<p:with-option name="debug-base-dir" select="$debug-base-dir" as="xs:anyURI" />
			</u:apply-bug-fixes>
			
		</p:otherwise>
	</p:choose>
	
</p:declare-step>