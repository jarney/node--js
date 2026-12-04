<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
	    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	    xmlns:int="http://jarney.github.io/nodejs/schema">
  
  <xsl:variable name="lower" select="'abcdefghijklmnopqrstuvwxyz'"/>
  <xsl:variable name="upper" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'"/>

  <xsl:template name="getterName">
    <xsl:param name="var"/>
    <xsl:text>get</xsl:text>
    <xsl:call-template name="nameAsClass">
      <xsl:with-param name="var" select="$var"/>
    </xsl:call-template>
  </xsl:template>

  <xsl:template name="setterName">
    <xsl:param name="var"/>
    <xsl:text>set</xsl:text>
    <xsl:call-template name="nameAsClass">
      <xsl:with-param name="var" select="$var"/>
    </xsl:call-template>
  </xsl:template>

  <xsl:template name="parameterName">
    <xsl:param name="var"/>
    <xsl:text>p</xsl:text>
    <xsl:call-template name="nameAsClass">
      <xsl:with-param name="var" select="$var"/>
    </xsl:call-template>
  </xsl:template>

  <xsl:template name="memberName">
    <xsl:param name="var"/>
    <xsl:text>m</xsl:text>
    <xsl:call-template name="nameAsClass">
      <xsl:with-param name="var" select="$var"/>
    </xsl:call-template>
  </xsl:template>
  
  <xsl:template name="nameAsMember">
    <xsl:param name="var"/>
    <xsl:choose>
      <xsl:when test="contains($var, '-')">
	<xsl:call-template name="firstLower">
	  <xsl:with-param name="var" select="substring-before($var, '-')"/>
	</xsl:call-template>
	<xsl:call-template name="nameAsClass">
	  <xsl:with-param name="var" select="substring-after($var, '-')"/>
	</xsl:call-template>
      </xsl:when>
      <xsl:otherwise>
	<xsl:call-template name="firstLower">
	  <xsl:with-param name="var" select="$var"/>
	</xsl:call-template>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <xsl:template name="nameAsClass">
    <xsl:param name="var"/>
    <xsl:choose>
      <xsl:when test="contains($var, '-')">
	<xsl:call-template name="firstUpper">
	  <xsl:with-param name="var" select="substring-before($var, '-')"/>
	</xsl:call-template>
	<xsl:call-template name="nameAsClass">
	  <xsl:with-param name="var" select="substring-after($var, '-')"/>
	</xsl:call-template>
      </xsl:when>
      <xsl:otherwise>
	<xsl:call-template name="firstUpper">
	  <xsl:with-param name="var" select="$var"/>
	</xsl:call-template>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <xsl:template name="name-remove-plural">
    <xsl:param name="var"/>
    <xsl:choose>
      <xsl:when test="contains($var, 's')">
	<xsl:value-of select="substring-before($var, 's')"/>
      </xsl:when>
      <xsl:otherwise>
	<xsl:value-of select="$var"/>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
  
  <xsl:template name="firstLower">
    <xsl:param name="var"/>
    <xsl:value-of select="translate(substring($var, 1, 1), $upper, $lower)"/>
    <xsl:value-of select="substring($var, 2)"/>
  </xsl:template>
  
  <xsl:template name="firstUpper">
    <xsl:param name="var"/>
    <xsl:value-of select="translate(substring($var, 1, 1), $lower, $upper)"/>
    <xsl:value-of select="substring($var, 2)"/>
  </xsl:template>
  
</xsl:stylesheet>
