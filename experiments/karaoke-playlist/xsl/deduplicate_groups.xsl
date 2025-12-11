<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:math="http://www.w3.org/2005/xpath-functions/math"
	exclude-result-prefixes="xs math"
	expand-text="true"
	version="3.0">
	
	<xsl:output indent="true" />
	
	<xsl:mode on-no-match="deep-copy" />
	
	<xsl:template match="/">
		<xsl:apply-templates />
	</xsl:template>
	
	
	<xsl:template match="song-list">
		<xsl:copy>
			<!-- xsl:apply-templates select="@*" /-->
			<xsl:for-each-group select="group" group-by="self::group/normalize-space(artists)">
				<group key="{current-grouping-key()}">
					<xsl:apply-templates select="current-group()[1]/artists" />
					<songs>
						<xsl:apply-templates select="current-group()/songs/song" />
					</songs>
				</group>
			</xsl:for-each-group>
		</xsl:copy>
	</xsl:template>
	
</xsl:stylesheet>