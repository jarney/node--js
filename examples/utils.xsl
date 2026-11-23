<xsl:stylesheet version="1.0"
	    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	    xmlns:codegen="http://jarney.github.io/nodejs/comment"
	    xmlns:int="http://jarney.github.io/nodejs/schema">

 <xsl:template name="substring-before">
    <xsl:param name="text" select="''"/>
    <xsl:choose>
      <xsl:when test="contains($text, ' ')">
	<xsl:value-of select="substring-before($text, ' ')"/>
      </xsl:when>
      <xsl:otherwise>
	<xsl:value-of select="$text"/>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
  
  <xsl:template name="substring-after">
    <xsl:param name="text" select="''"/>
    <xsl:choose>
      <xsl:when test="contains($text, ' ')">
	<xsl:value-of select="substring-after($text, ' ')"/>
      </xsl:when>
      <xsl:otherwise>
	<xsl:value-of select="''"/>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
  
  <!--
    - This is a c comment processor, but we need to handle
    - the leftover at the end when the beginning is finished.
    -->
  <xsl:template name="wrap_lines">
    <xsl:param name="beforetext" select="''"/>
    <xsl:param name="aftertext" select="''"/>
    <xsl:param name="eachline" select="','"/>
    <xsl:choose>
      <xsl:when test="string-length($beforetext) &gt; 60">
	<xsl:value-of select="$eachline"/>
	<xsl:value-of select="normalize-space($beforetext)"/>
	<xsl:text>&#xa;</xsl:text>
	<xsl:choose>
	  <xsl:when test="string-length($aftertext) &gt; 60">
	    <xsl:call-template name="wrap_lines">
	      <xsl:with-param name="beforetext" select="''"/>
	      <xsl:with-param name="aftertext" select="$aftertext"/>
	      <xsl:with-param name="eachline" select="$eachline"/>
	    </xsl:call-template>
	  </xsl:when>
	  <xsl:otherwise>
	    <xsl:value-of select="$eachline"/>
	    <xsl:value-of select="normalize-space($aftertext)"/>
	    <xsl:text>&#xa;</xsl:text>
	  </xsl:otherwise>
	</xsl:choose>
      </xsl:when>
      <xsl:otherwise>
	<xsl:variable name="addbefore">
	  <xsl:call-template name="substring-before">
	    <xsl:with-param name="text" select="$aftertext"/>
	  </xsl:call-template>
	</xsl:variable>
	<xsl:variable name="newbefore" select="concat($beforetext, concat(' ', $addbefore))"/>
	<xsl:variable name="newafter" select="substring($aftertext, string-length($addbefore) + 2)"/>
	<xsl:choose>
	  <xsl:when test="string-length($newafter) &gt; 0">
	    <xsl:call-template name="wrap_lines">
	      <xsl:with-param name="beforetext" select="$newbefore"/>
	      <xsl:with-param name="aftertext" select="$newafter"/>
	      <xsl:with-param name="eachline" select="$eachline"/>
	    </xsl:call-template>
	  </xsl:when>
	  <xsl:otherwise>
	    <xsl:value-of select="$eachline"/>
	    <xsl:value-of select="$newbefore"/>
	    <xsl:text>&#xa;</xsl:text>
	  </xsl:otherwise>
	</xsl:choose>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <xsl:template name="indent">
    <xsl:param name="indent" select="0"/>
    <xsl:call-template name="indent-internal">
      <xsl:with-param name="prefix" select="''"/>
      <xsl:with-param name="indent" select="$indent"/>
    </xsl:call-template>
  </xsl:template>
  
  <xsl:template name="indent-internal">
    <xsl:param name="prefix"/>
    <xsl:param name="indent" select="0"/>
    <xsl:choose>
      <xsl:when test="$indent &lt;= 0">
	<xsl:value-of select="$prefix"/>
      </xsl:when>
      <xsl:otherwise>
	<xsl:call-template name="indent-internal">
	  <xsl:with-param name="prefix" select="concat($prefix, ' ')"/>
	  <xsl:with-param name="indent" select="$indent - 1"/>
	</xsl:call-template>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
  
</xsl:stylesheet>
