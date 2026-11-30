<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
	    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	    xmlns:codegen="http://jarney.github.io/nodejs/schema">
  <xsl:output method="xml"
	  indent="yes"
	  encoding="UTF-8"
	  media-type="string"
	  />

  <xsl:template match="/">
    <xsl:for-each select="codegen:interface/codegen:import">
      <xsl:element name="xsd:include">
	<xsl:attribute name="name" select="@name"/>
      </xsl:element>
      <xsl:text>&#xa;</xsl:text>
    </xsl:for-each>
  </xsl:template>

</xsl:stylesheet>
