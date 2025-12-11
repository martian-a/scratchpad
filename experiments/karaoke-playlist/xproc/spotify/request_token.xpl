<?xml version="1.0" encoding="UTF-8"?>
<p:declare-step
	xmlns:c="http://www.w3.org/ns/xproc-step"
	xmlns:m="http://xylarium.org/ns/xml/documentation"
	xmlns:p="http://www.w3.org/ns/xproc"      
	xmlns:xs="http://www.w3.org/2001/XMLSchema"  
	xmlns:u="http://xylarium.org/ns/xproc/steps/utils"
	name="spotify-request-token"
	type="u:spotify-request-token"
	version="3.1">
	
	
	<p:output port="result"/>
	
	<p:option name="client-id" as="xs:string" />
	<p:option name="client-secret" as="xs:string" />
	<p:option name="request-url" select="'https://accounts.spotify.com/api/token'" as="xs:anyURI" />
	
	<!-- p:www-form-urlencode>
		<p:with-option name="parameters" select="map {
				'grant_type' : 'client_credentials'
			}" />
	</p:www-form-urlencode -->
	
	<p:http-request method="POST" message="Request: {$request-url}">
		<p:with-option name="href" select="$request-url" />
		<p:with-option name="parameters" select="map { 'json' : 'true'  }" />
		<p:with-option name="auth" select="map {
				'auth-method' : 'Basic', 
				'username' : '{$client-id}',
				'password' : '{$client-secret}'
			}" />
		<p:with-input>
			<p:inline content-type="text/plain">grant_type : 'client_credentials'</p:inline>
		</p:with-input>
	</p:http-request>
	
</p:declare-step>