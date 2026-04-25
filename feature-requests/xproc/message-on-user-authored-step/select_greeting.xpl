<?xml version="1.0" encoding="UTF-8"?>
<?xml-model href=""?>
<p:declare-step
    xmlns:c="http://www.w3.org/ns/xproc-step"
    xmlns:fn="http://www.w3.org/2005/xpath-functions"
    xmlns:m="http://xylarium.org/ns/xml/documentation"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:p="http://www.w3.org/ns/xproc"      
    xmlns:xs="http://www.w3.org/2001/XMLSchema"  
    xmlns:u="http://xylarium.org/ns/xproc/steps/utils"   
    exclude-inline-prefixes="#all"
    expand-text="true"
    name="select-greeting"
    type="u:select-greeting"
    version="3.1">
	
	<p:input port="source" primary="true" content-types="text/xml" />
    		
    <p:output port="result" sequence="true" />

	<p:choose>
		<p:when test="/*/greeting">
			
			<p:variable name="total-greetings" select="count(/*/greeting)" as="xs:integer" />
			<p:variable name="random-number" select="fn:random-number-generator()['next']?permute(1 to $total-greetings)[1]" as="xs:integer" />
			
			<p:filter select="/*/greeting[{$random-number}]" />
			
		</p:when>
		<p:otherwise>
			<p:identity>
				<p:with-input>
					<p:empty />
				</p:with-input>
			</p:identity>
		</p:otherwise>
	</p:choose>
	
</p:declare-step>