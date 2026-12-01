<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
	    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	    xmlns:codegen="http://jarney.github.io/nodejs/schema"
	    xmlns:targetNamespace="http://www.w3.org/2001/XMLSchema"
	    xmlns:xalan="http://xml.apache.org/xslt"
	    >
  <xsl:output method="xml"
	  indent="yes"
	  encoding="ASCII"
	  media-type="string"
          xalan:indent-amount="4"
	  />
  <xsl:strip-space elements="*"/>

  <xsl:template match="/">

    <xsl:element name="xsd:schema">
      <xsl:attribute name="elementFormDefault">
	<xsl:value-of select="'qualified'"/>
      </xsl:attribute>
      <xsl:attribute name="attributeFormDefault">
	<xsl:value-of select="'unqualified'"/>
      </xsl:attribute>
    
      <xsl:for-each select="codegen:interface/codegen:import">
	<xsl:element name="xsd:include">
	  <xsl:attribute name="name">
	    <xsl:value-of select="@name"/>
	  </xsl:attribute>
	</xsl:element>
	<xsl:text>&#xa;</xsl:text>
      </xsl:for-each>

      <xsl:for-each select="codegen:interface/codegen:data-type">
	<xsl:element name="xsd:complexType">
	  <xsl:attribute name="name">
	    <xsl:value-of select="@name"/>
	  </xsl:attribute>
	  
	  <xsl:element name="xsd:all">
	    <xsl:for-each select="codegen:field">
	      <xsl:choose>
		<xsl:when test="@type='list'">
		  <xsl:element name="xsd:element">
		    <xsl:attribute name="name">
		      <xsl:value-of select="@name"/>
		    </xsl:attribute>
		    <xsl:attribute name="type">
		      <xsl:value-of select="codegen:value/@type"/>
		    </xsl:attribute>
		  </xsl:element>
		</xsl:when>
	      </xsl:choose>
	    </xsl:for-each>
	  </xsl:element>
	  <xsl:for-each select="codegen:field">
	    <xsl:choose>
	      <xsl:when test="@type='string' or @type='enum' or @type='integer'">
		<xsl:element name="xsd:attribute">
		  <xsl:attribute name="xsd:attribute">
		    <xsl:value-of select="@name"/>
		  </xsl:attribute>
		</xsl:element>
	      </xsl:when>
	    </xsl:choose>
	  </xsl:for-each>
	</xsl:element>
      </xsl:for-each>
      
<!--
-  <xsd:complexType name="DataType">
-    <xsd:all>
-      <xsd:element name="metadata" type="node:Metadata" minOccurs="0" maxOccurs="1"/>
-    </xsd:all>
-    <xsd:attribute name="id"/>
-    <xsd:attribute name="name"/>
-  </xsd:complexType>
-->

      
    </xsl:element>
  </xsl:template>

</xsl:stylesheet>


