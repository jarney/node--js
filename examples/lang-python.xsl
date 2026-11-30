<xsl:stylesheet version="1.0"
	    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	    xmlns:codegen="http://jarney.github.io/nodejs/comment"
	    xmlns:int="http://jarney.github.io/nodejs/schema">


  <xsl:template match="int:data-type" mode="python_declare_data_type">
    <xsl:text>class </xsl:text>
    <xsl:call-template name="nameAsClass">
      <xsl:with-param name="var" select="@name"/>
    </xsl:call-template>
    <xsl:text>:&#xa;</xsl:text>
  </xsl:template>

  
</xsl:stylesheet>
