<?xml version="1.0" encoding="UTF-8"?>
<p:declare-step
    xmlns:c="http://www.w3.org/ns/xproc-step"
    xmlns:m="http://xylarium.org/ns/xml/documentation"
    xmlns:p="http://www.w3.org/ns/xproc"      
    xmlns:xs="http://www.w3.org/2001/XMLSchema"  
    xmlns:u="http://xylarium.org/ns/xproc/steps/utils"   
    name="karaoke-fix-up"
    type="u:karaoke-fix-up"
    version="3.1">
    
    <p:documentation>
    	<m:document>
    		<m:title>Karaoke Fix-up</m:title>
    		<m:desc>Applies fixes to the input for karaoke2spotify</m:desc>
    		<m:contributors>
    			<m:original-author>Sheila Thomson</m:original-author>
    		</m:contributors>
    		<m:note>As far as I know, this only works for song lists published by The Old School Yard in Borough, London.</m:note>
    		<m:history created="2025-10-07" />
    	</m:document>
    </p:documentation>
	
	<p:import href="apply_bug_fixes.xpl" />
    
	<p:documentation>
		<m:component>
			<m:desc>A file containing a copy of the text in a song list PDF published by The Old Schol Yard.</m:desc>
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
		<m:component>The source data still serialised as text.</m:component>
	</p:documentation>
    <p:output port="result" primary="true" sequence="false" />
	
	
	<p:documentation>
		<m:component>Set to true to create additional outputs for debugging (default: false).</m:component>
	</p:documentation>
	<p:option name="max-iterations" select="3" as="xs:integer" />

	<p:documentation>
		<m:component>How many iterations have already been applied.</m:component>
	</p:documentation>
	<p:option name="iteration" select="1" as="xs:integer" />	
	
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
	
	<p:variable name="debug-dir" select="string-join(($debug-base-dir, tokenize(static-base-uri(), '/')[position() = last()], $iteration), '/')" />
	
	<p:sink use-when="$debug" />
	
	<p:store href="{$debug-dir}/fix_list.xml" use-when="$debug">
		<p:with-input port="source" pipe="bug-fixes@karaoke-fix-up" />
	</p:store>
	
	<p:sink use-when="$debug" />
	
	<p:store href="{$debug-dir}/source.txt" use-when="$debug">
		<p:with-input port="source" pipe="source@karaoke-fix-up" />
	</p:store>
	
	<p:documentation>
		<m:component>Generic bug fixes</m:component>
	</p:documentation>
	<p:group>
				
		<p:documentation>
			<m:component>Ensure that the text document ends with a line feed, otherwise the iXML step will throw an error.</m:component>
		</p:documentation>
		<p:text-join suffix="{codepoints-to-string(10)}" />
		
		<p:documentation>
			<m:component>Line break after a line break.</m:component>
		</p:documentation>
		<p:text-replace pattern="(\n)\n+" replacement="$1" />
		
		<p:documentation>
			<m:component>Line break before a song code.</m:component>
		</p:documentation>
		<p:text-replace pattern="\n([A-Z]{{2}}[0-9]{{5}}\n)" replacement=" $1" />
		
		<p:documentation>
			<m:component>Line break before multiplex, clean, radio, duet or explicit marker.</m:component>
		</p:documentation>
		<p:text-replace pattern="\n *(\((Multiplex|Clean|Radio Edit|Duet Version|Explicit|Live)\))" replacement=" $1" />		
				
		<p:documentation>
			<m:component>Missing space before multiplex, clean, radio, duet or explicit marker.</m:component>
		</p:documentation>
		<p:text-replace pattern="([^ ])(\((Multiplex|Clean|Radio Edit|Duet Version|Explicit|Live)\))" replacement="$1 $2" />		
		
		<p:documentation>
			<m:component>Duplicate multiplex</m:component>
		</p:documentation>
		<p:text-replace pattern="(\(Multiplex\))\s*\(Multiplex\)" replacement="$1" />				
		
		<p:documentation>
			<m:component>Line break before remix marker.</m:component>
		</p:documentation>
		<p:text-replace pattern="\n *(\([^\)]*Remix\))" replacement=" $1" />
		
		<p:documentation>
			<m:component>Missing space before remix marker.</m:component>
		</p:documentation>
		<p:text-replace pattern="([^ ])(\([^\)]*Remix\))" replacement="$1 $2" />
		
		<p:documentation>
			<m:component>Line break before a song code (again).</m:component>
		</p:documentation>
		<p:text-replace pattern="\n([A-Z]{{2}}[0-9]{{5}}\n)" replacement=" $1" />
		
		<p:documentation>
			<m:component>Line break after " And".</m:component>
		</p:documentation>
		<p:text-replace pattern="( And)\n([^\n]*)" replacement="$1 $2" />
		
		<p:documentation>
			<m:component>Line break before "And ".</m:component>
		</p:documentation>
		<p:text-replace pattern="([A-Za-z])\n(And )" replacement="$1 $2" />
		
		<p:documentation>
			<m:component>Line break before an ampersand.</m:component>
		</p:documentation>
		<p:text-replace pattern="([A-Za-z])\n(&amp; )" replacement="$1 $2" />
		
		<p:documentation>
			<m:component>Line break after ",".</m:component>
		</p:documentation>
		<p:text-replace pattern="(,)\n([^\n])" replacement="$1 $2" />
		
		<p:documentation>
			<m:component>Multiple spaces.</m:component>
		</p:documentation>
		<p:text-replace pattern="( ) +" replacement="$1" />
	</p:group>

	<p:store href="{$debug-dir}/generic.{$iteration}.txt" use-when="$debug" />


	<p:documentation>
		<m:component>Song-specific bug fixes</m:component>
	</p:documentation>
	<p:group>		
		
		<u:apply-bug-fixes>
			<p:with-input port="bug-fixes" pipe="bug-fixes@karaoke-fix-up" />	
			<p:with-option name="debug-base-dir" select="$debug-dir" as="xs:anyURI" />
		</u:apply-bug-fixes>
		
		<p:store href="{$debug-dir}/applied.txt" use-when="$debug" />
		
		<p:documentation>
			<m:component>Line break in middle of "Duet Ve" and missing text (within Dua Lipa song).</m:component>
		</p:documentation>
		<p:text-replace pattern="(Duet)\n(Ve) (ME06554\n)" replacement="$1 $2rsion) $3" />
		
		<p:documentation>
			<m:component>Song title merged with artists (within Whitney Houston song).</m:component>
		</p:documentation>
		<p:text-replace pattern="(Q)(\n)(Tip) - (Fine)" replacement="$1-$3$2$4" />
		
		<p:documentation>
			<m:component>Song title merged with artists (within Commodores song).</m:component>
		</p:documentation>
		<p:text-replace pattern="(\n)(Commodores) - (Still)" replacement="$1$2$1$3" />
		
		<p:documentation>
			<m:component>Missing text (within Thug song).</m:component>
		</p:documentation>
		<p:text-replace pattern="(Duet Vers) (ME05841\n)" replacement="$1ion) $2" />
		
		<p:documentation>
			<m:component>Missing text (within Thug song).</m:component>
		</p:documentation>
		<p:text-replace pattern="(\(Bitches Love Me)\s" replacement="$1)" />
		
		<p:documentation>
			<m:component>Extra bracket (within Dolla $Ign song).</m:component>
		</p:documentation>
		<p:text-replace pattern=" \(( ME05886)" replacement="$1" />
		
	</p:group>
	
	<p:store href="{$debug-dir}/song_specific.{$iteration}.txt" use-when="$debug" />
	
	<p:choose>
		<p:when test="$iteration &lt; $max-iterations">
			<u:karaoke-fix-up>
				<p:with-input port="bug-fixes" pipe="bug-fixes@karaoke-fix-up" />
				<p:with-option name="iteration" select="$iteration + 1" />
				<p:with-option name="max-iterations" select="$max-iterations" />
				<p:with-option name="debug-base-dir" select="$debug-base-dir" as="xs:anyURI" />
			</u:karaoke-fix-up>
		</p:when>
		<p:otherwise>
			<p:identity />
		</p:otherwise>
	</p:choose>
	
</p:declare-step>