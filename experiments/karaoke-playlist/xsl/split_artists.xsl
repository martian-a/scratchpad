<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:math="http://www.w3.org/2005/xpath-functions/math"
	exclude-result-prefixes="xs math"
	expand-text="true"
	version="3.0">
	
	<xsl:output indent="true" />
	
	<xsl:mode on-no-match="shallow-copy" />

	
	
	<xsl:template match="artist[contains(., ', ')]">
		<xsl:for-each select="tokenize(self::artist, ', ')">
			<artist>{.}</artist><xsl:if test="position() != last()">, </xsl:if>
		</xsl:for-each>
	</xsl:template>
	
</xsl:stylesheet>