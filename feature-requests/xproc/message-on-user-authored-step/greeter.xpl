<?xml version="1.0" encoding="UTF-8"?>
<p:declare-step
	xmlns:c="http://www.w3.org/ns/xproc-step"  
	xmlns:fn="http://www.w3.org/2005/xpath-functions"
	xmlns:m="http://xylarium.org/ns/xml/documentation"
	xmlns:map="http://www.w3.org/2005/xpath-functions/map"
	xmlns:p="http://www.w3.org/ns/xproc"      
	xmlns:xs="http://www.w3.org/2001/XMLSchema"  
	xmlns:u="http://xylarium.org/ns/xproc/steps/utils"   
	exclude-inline-prefixes="#all"
	name="greeter"
	type="u:greeter"
	version="3.1">
	
	<p:import href="select_greeting.xpl" />
	
	<p:input port="source" primary="true">
		<p:inline content-type="text/xml">
			<greetings>
				<greeting xml:lang="cs">Ahoj světe!</greeting>
				<greeting xml:lang="de">Hallo Welt!</greeting>
				<greeting xml:lang="en">Hello, World!</greeting>				
				<greeting xml:lang="es">¡Hola Mundo!</greeting>
				<greeting xml:lang="fr">Bonjour le monde!</greeting>
				<greeting xml:lang="it">Ciao mondo!</greeting>
				<greeting xml:lang="mi">Kia ora, e te Ao!</greeting>
				<greeting xml:lang="pt">Olá, mundo!</greeting>
				<greeting xml:lang="sv">Hej, Världen!</greeting>
			</greetings>
		</p:inline>
	</p:input>
	
	<p:output port="result" sequence="true" />
	
	<u:select-greeting p:message="Someone's approaching, what do I say?!" />
		
</p:declare-step>