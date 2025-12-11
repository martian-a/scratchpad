<?xml version="1.0" encoding="UTF-8"?>
<p:declare-step
    xmlns:c="http://www.w3.org/ns/xproc-step"
    xmlns:m="http://xylarium.org/ns/xml/documentation"
    xmlns:p="http://www.w3.org/ns/xproc"      
    xmlns:xs="http://www.w3.org/2001/XMLSchema"  
    xmlns:u="http://xylarium.org/ns/xproc/steps/utils"   
    name="karaoke-text2spotify"
    type="u:karaoke-text2spotify"
    version="3.1">
    
    <p:documentation>
    	<m:document>
    		<m:title>Karaoke Text to Spotify Playlist</m:title>
    		<m:desc>Creates a Spotify playlist from the text copied from a PDF karaoke song list.</m:desc>
    		<m:contributors>
    			<m:original-author>Sheila Thomson</m:original-author>
    		</m:contributors>
    		<m:note>As far as I know, this only works for song lists published by The Old School Yard in Borough, London.</m:note>
    		<m:history created="2025-08-03" />
    	</m:document>
    </p:documentation>
	
	<p:import href="xproc/song-list-txt2xml/karaoke_txt2xml.xpl" />
    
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
		<p:document href="schemas/karaoke_song_list.ixml" />
	</p:input>		
		
		
	<p:documentation>
		<m:component>The source data serialised as XML.</m:component>
	</p:documentation>
    <p:output port="result" primary="true" sequence="false" />   
	
	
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

	<p:store href="{$debug-dir}/source.txt" use-when="$debug" />
	
	<u:karaoke-text2xml>
		<p:with-input port="grammar" pipe="grammar@karaoke-text2spotify" />
		<p:with-input port="bug-fixes" pipe="bug-fixes@karaoke-text2spotify" />
		<p:with-option name="debug-base-dir" select="$debug-dir" as="xs:anyURI" />
		<p:with-option name="max-iterations" select="$max-iterations" as="xs:integer" />
	</u:karaoke-text2xml>
	
	<p:store href="{$debug-dir}/karaoke_song_list.xml" use-when="$debug" />
	
	<p:viewport match="/song-list/group">
		
		<p:variable name="artists" select="/group/@key" as="xs:string" />		
		
		
		<p:viewport match="songs/song">
			
			<p:variable name="title" select="/song/string(.)" as="xs:string" />
			
			<p:add-attribute match="/song" attribute-name="query">
				<p:with-option name="attribute-value" select="concat('track:', $title, ' artist:', $artists)" />
			</p:add-attribute>
			
		</p:viewport>
		
	</p:viewport>

	<p:store href="{$debug-dir}/song_queries.unencoded.xml" use-when="$debug" />
	
	<p:viewport match="/song-list/group/songs/song">
		
		<p:add-attribute match="/song" attribute-name="uri-encoded-query">
			<p:with-option name="attribute-value" select="encode-for-uri(/song/@query)" />
		</p:add-attribute>
		
	</p:viewport>
	
	<p:viewport match="/song-list/group[1]/songs/song">
		
		<p:variable name="endpoint-url" select="'https://api.spotify.com/v1/search'" as="xs:anyURI" />
		<p:variable name="request-url" select="concat($endpoing-url, '?q=', /song/@uri-encoded-query, codepoints-to-string(26), 'type=track', codepoints-to-string(26), 'market=GB')" as="xs:anyURI" />
		
		<p:http-request method="GET" message="Request: {$request-url}">
			<p:with-option name="href" select="$request-url" />
			<p:with-option name="auth" select="map { 'secret' : '9bdfa38e087b4f0da1f4ec2f797ebc36', 'id' : 'c690d9e24cae4fc5b6b2f905b39633f0'}" />
		</p:http-request>
		
	</p:viewport>
	
</p:declare-step>