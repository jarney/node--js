<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
	    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	    xmlns:node="http://jarney.github.io/nodejs/schema"
	    xmlns:targetNamespace="http://www.w3.org/2001/XMLSchema"
	    >
  <xsl:include href="utils.xsl"/>
  <xsl:include href="naming.xsl"/>

  <xsl:output method="xml"
	      encoding="UTF-8"
	      media-type="string"
	      indent="yes"
	      />
  
  <xsl:template match="/">
    <xsl:element name="xsd:schema">
      <xsl:attribute name="elementFormDefault">
	<xsl:value-of select="'qualified'"/>
      </xsl:attribute>
      <xsl:attribute name="attributeFormDefault">
	<xsl:value-of select="'unqualified'"/>
      </xsl:attribute>
      <xsl:attribute name="targetNamespace">
	<xsl:value-of select="'http://jarney.github.io/nodejs/schema'"/>
      </xsl:attribute>
      <xsl:attribute name="xmlns__node">http://jarney.github.io/nodejs/schema</xsl:attribute>
      
      <xsl:for-each select="node:interface/node:import">
	<xsl:element name="xsd:include">
	  <xsl:attribute name="schemaLocation">
	    <xsl:value-of select="@name"/><xsl:text>.xsd</xsl:text>
	  </xsl:attribute>
	</xsl:element>
      </xsl:for-each>

      <!-- Enum types -->
      <xsl:for-each select="node:interface/node:data-type/node:field[@type='enum']">
	<xsl:element name="xsd:simpleType">
	  <xsl:attribute name="name">
	    <xsl:call-template name="nameAsClass">
	      <xsl:with-param name="var">
		<xsl:value-of select="../@name"/>
		<xsl:text>-</xsl:text>
		<xsl:value-of select="@name"/>
	      </xsl:with-param>
	    </xsl:call-template>
	  </xsl:attribute>
	  
	  <xsl:element name="xsd:restriction">
	    <xsl:attribute name="base">xsd:string</xsl:attribute>
	    <xsl:for-each select="node:enum">
	      <xsl:element name="xsd:enumeration">
		<xsl:attribute name="value">
		  <xsl:value-of select="@name"/>
		</xsl:attribute>
	      </xsl:element>
	    </xsl:for-each>
	  </xsl:element>
	</xsl:element>
	
      </xsl:for-each>

      <xsl:for-each select="node:interface/node:list">
	<xsl:element name="xsd:complexType">
	  <xsl:attribute name="name">
	    <xsl:value-of select="@name"/>
	  </xsl:attribute>
	  <xsl:element name="xsd:sequence">
	    <xsl:element name="xsd:element">
	      <xsl:attribute name="name">
		<xsl:value-of select="@elementName"/>
	      </xsl:attribute>
	      <xsl:attribute name="minOccurs">0</xsl:attribute>
	      <xsl:attribute name="maxOccurs">unbounded</xsl:attribute>
	      <xsl:attribute name="type">
		<xsl:text>node:</xsl:text>
		<xsl:value-of select="@type"/>
	      </xsl:attribute>
	    </xsl:element>
	  </xsl:element>
	</xsl:element>
      </xsl:for-each>
      
      <xsl:for-each select="node:interface/node:data-type">
	<xsl:element name="xsd:complexType">
	  <xsl:attribute name="name">
	    <xsl:value-of select="@name"/>
	  </xsl:attribute>
	  
	  <xsl:element name="xsd:all">
	    <xsl:for-each select="node:field">
	      <xsl:choose>
		<xsl:when test="@type='list'">
		  <xsl:element name="xsd:element">
		    <xsl:attribute name="name">
		      <xsl:value-of select="@name"/>
		    </xsl:attribute>
		    <xsl:attribute name="minOccurs">0</xsl:attribute>
		    <xsl:attribute name="maxOccurs">1</xsl:attribute>
                   <xsl:attribute name="type" namespace="http://jarney.github.io/nodejs/schema">
                     <xsl:value-of select="node:value/@type"/>
                   </xsl:attribute>
		  </xsl:element>
		</xsl:when>
		<xsl:when test="@type='string' or @type='enum' or @type='integer' or @type='boolean'"></xsl:when>
		<xsl:otherwise>
		  <xsl:element name="xsd:element">
		    <xsl:attribute name="name">
		      <xsl:value-of select="@name"/>
		    </xsl:attribute>
		    <xsl:choose>
		      <xsl:when test="@required = 'true'">
			<xsl:attribute name="minOccurs">1</xsl:attribute>
			<xsl:attribute name="maxOccurs">1</xsl:attribute>
		      </xsl:when>
		      <xsl:otherwise>
			<xsl:attribute name="minOccurs">0</xsl:attribute>
			<xsl:attribute name="maxOccurs">1</xsl:attribute>
		      </xsl:otherwise>
		    </xsl:choose>
		    <xsl:attribute name="type">
		      <xsl:text>node:</xsl:text>
		      <xsl:value-of select="@type"/>
		    </xsl:attribute>
		  </xsl:element>
                </xsl:otherwise>
	      </xsl:choose>
	    </xsl:for-each>
	  </xsl:element>
	  <xsl:for-each select="node:field">
	    <xsl:choose>
              <xsl:when test="@type='string' or @type='enum' or @type='integer' or @type='boolean'">
		<xsl:element name="xsd:attribute">
		  <xsl:attribute name="name">
		    <xsl:value-of select="@name"/>
		  </xsl:attribute>
		  <xsl:choose>
		    <xsl:when test="@type='string'">
		      <xsl:attribute name="type">xsd:string</xsl:attribute>
		    </xsl:when>
		    <xsl:when test="@type='integer'">
		      <xsl:attribute name="type">xsd:decimal</xsl:attribute>
		    </xsl:when>
		    <xsl:when test="@type='boolean'">
		      <xsl:attribute name="type">xsd:boolean</xsl:attribute>
		    </xsl:when>
		    <xsl:when test="@type='enum'">
		      <xsl:attribute name="type" namespace="http://jarney.github.io/nodejs/schema">
			<xsl:call-template name="nameAsClass">
			  <xsl:with-param name="var">
			    <xsl:value-of select="@name"/>
			  </xsl:with-param>
			</xsl:call-template>
			<xsl:text>Type</xsl:text>
		      </xsl:attribute>
		    </xsl:when>
		  </xsl:choose>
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


