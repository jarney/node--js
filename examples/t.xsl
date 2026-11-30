<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
	    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	    xmlns:int="http://jarney.github.io/nodejs/schema"
	    >
  <xsl:include href="utils.xsl"/>
  <xsl:include href="naming.xsl"/>
  <xsl:include href="lang-c.xsl"/>
  <xsl:include href="lang-python.xsl"/>
  
  <xsl:output method="text"
	  indent="yes"
	  encoding="UTF-8"
	  media-type="string"
	  />

  <xsl:param name="type" select="'cpp'"/>
  
  <xsl:template match="/">
    
    <xsl:choose>
      <!-- Generate a C/C++ class -->
      <xsl:when test="$type = 'cpp'">
	<xsl:text>#include "</xsl:text>
	<xsl:value-of select="int:interface/int:data-type/@name"/>
	<xsl:text>.hpp"&#xa;</xsl:text>
	<xsl:text>&#xa;</xsl:text>
	<xsl:for-each select="int:interface/int:data-type">
	  <xsl:apply-templates select="." mode="c_define_data_type"/>
	</xsl:for-each>
      </xsl:when>
      <xsl:when test="$type = 'hpp'">
	<xsl:text>#pragma once&#xa;</xsl:text>
	<xsl:text>#include &lt;string&gt;&#xa;</xsl:text>
	<xsl:text>#include &lt;optional&gt;&#xa;</xsl:text>
	<xsl:text>#include &lt;vector&gt;&#xa;</xsl:text>
	<xsl:text>#include &lt;map&gt;&#xa;</xsl:text>
	<xsl:text>#include "List.hpp"&#xa;</xsl:text>
	
	<xsl:for-each select="int:interface/int:import">
	  <xsl:text>#include &lt;</xsl:text>
	  <xsl:value-of select="@name"/>
	  <xsl:text>.hpp&gt;&#xa;</xsl:text>
	</xsl:for-each>
	
	<xsl:for-each select="int:interface/int:data-type">
	  <xsl:apply-templates select="." mode="c_declare_data_type"/>
	</xsl:for-each>
	
      </xsl:when>
      <xsl:when test="$type = 'python'">
	<xsl:for-each select="int:interface/int:data-type">
	  <xsl:apply-templates select="." mode="python_declare_data_type"/>
	</xsl:for-each>
      </xsl:when>
      <xsl:otherwise>
	<xsl:text>Please select a type to generate</xsl:text>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
  
</xsl:stylesheet>
 
