<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
	    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	    xmlns:codegen="http://jarney.github.io/nodejs/comment"
	    xmlns:int="http://jarney.github.io/nodejs/schema"
	    >
  <xsl:include href="naming.xsl"/>
  <xsl:output method="text"
	  indent="yes"
	  encoding="UTF-8"
	  media-type="string"
	  />

  <xsl:template match="/">

    <xsl:for-each select="int:interface/int:import">
      <xsl:text>#include &lt;</xsl:text>
      <xsl:value-of select="@name"/>
      <xsl:text>&gt;&#xa;</xsl:text>
    </xsl:for-each>
    
    <xsl:for-each select="int:interface/int:data-type">
      <xsl:apply-templates select="." mode="declare"/>
    </xsl:for-each>

    <xsl:for-each select="int:interface/int:data-type">
      <xsl:apply-templates select="." mode="define"/>
    </xsl:for-each>
  </xsl:template>

  <xsl:template match="int:field" mode="declare_members">
    <xsl:text>    </xsl:text>
    <xsl:call-template name="c_type">
      <xsl:with-param name="type" select="@type"/>
    </xsl:call-template>
    <xsl:text> </xsl:text>
    <xsl:call-template name="memberName">
      <xsl:with-param name="var" select="@name"/>
    </xsl:call-template>
    <xsl:text>;&#xa;</xsl:text>
  </xsl:template>

  <xsl:template match="int:field" mode="declare_accessors">
    <xsl:text>    </xsl:text>
    <xsl:call-template name="c_type">
      <xsl:with-param name="type" select="@type"/>
    </xsl:call-template>
    <xsl:text>&amp; </xsl:text>
    <xsl:call-template name="getterName">
      <xsl:with-param name="var" select="@name"/>
    </xsl:call-template>
    <xsl:text>(void) const;&#xa;</xsl:text>

    <xsl:text>    void </xsl:text>
    <xsl:text> </xsl:text>
    <xsl:call-template name="setterName">
      <xsl:with-param name="var" select="@name"/>
    </xsl:call-template>
    <xsl:text>(</xsl:text>
    <xsl:call-template name="c_type">
      <xsl:with-param name="type" select="@type"/>
    </xsl:call-template>
    <xsl:text> </xsl:text>
    <xsl:call-template name="parameterName">
      <xsl:with-param name="var" select="@name"/>
    </xsl:call-template>
    <xsl:text>);&#xa;</xsl:text>
    <xsl:text>&#xa;</xsl:text>
  </xsl:template>

  <xsl:template match="int:field" mode="define_accessors">
    <!--
	type & Class::getX(void) const { return mX; }
    -->
    <xsl:param name="className" select="'default'"/>
    <xsl:call-template name="c_type">
      <xsl:with-param name="type" select="@type"/>
    </xsl:call-template>
    <xsl:text>&amp; &#xa;</xsl:text>
    <xsl:value-of select="$className"/>
    <xsl:text>::</xsl:text>
    <xsl:call-template name="getterName">
      <xsl:with-param name="var" select="@name"/>
    </xsl:call-template>
    <xsl:text>(void) const&#xa;</xsl:text>
    <xsl:text>{&#xa;</xsl:text>
    <xsl:text>    return </xsl:text>
    <xsl:call-template name="memberName">
      <xsl:with-param name="var" select="@name"/>
    </xsl:call-template>
    <xsl:text>;&#xa;</xsl:text>
    <xsl:text>}&#xa;</xsl:text>
    <xsl:text>&#xa;</xsl:text>

    <!--
	void setX(type pX) { mX = pX; }
    -->
    <xsl:text>void</xsl:text>
    <xsl:text>&#xa;</xsl:text>
    <xsl:value-of select="$className"/>
    <xsl:text>::</xsl:text>
    <xsl:call-template name="setterName">
      <xsl:with-param name="var" select="@name"/>
    </xsl:call-template>
    <xsl:text>(</xsl:text>
    <xsl:call-template name="c_type">
      <xsl:with-param name="type" select="@type"/>
    </xsl:call-template>
    <xsl:text> </xsl:text>
    <xsl:call-template name="parameterName">
      <xsl:with-param name="var" select="@name"/>
    </xsl:call-template>
    <xsl:text>)&#xa;</xsl:text>
    <xsl:text>{&#xa;</xsl:text>
    <xsl:text>    </xsl:text>
    <xsl:call-template name="memberName">
      <xsl:with-param name="var" select="@name"/>
    </xsl:call-template>
    <xsl:text> = </xsl:text>
    <xsl:call-template name="parameterName">
      <xsl:with-param name="var" select="@name"/>
    </xsl:call-template>
    <xsl:text>;&#xa;</xsl:text>
    <xsl:text>}&#xa;</xsl:text>
    <xsl:text>&#xa;</xsl:text>
  </xsl:template>
  
  <xsl:template match="int:data-type" mode="define">
    <xsl:variable name="className" select="@name"/>
    <xsl:apply-templates select="int:field" mode="define_accessors">
      <xsl:with-param name="className" select="$className"/>
    </xsl:apply-templates>
  </xsl:template>
  
  <xsl:template match="int:data-type" mode="declare">

    <xsl:text>class </xsl:text>
    <xsl:call-template name="nameAsClass">
      <xsl:with-param name="var" select="@name"/>
    </xsl:call-template>
    <xsl:text> {&#xa;</xsl:text>
    <xsl:text>public:&#xa;</xsl:text>

    <!-- Default Constructor -->
    <xsl:text>    </xsl:text>
    <xsl:call-template name="nameAsClass">
      <xsl:with-param name="var" select="@name"/>
    </xsl:call-template>
    <xsl:text>() = default;&#xa;</xsl:text>

    <!-- Copy Constructor -->
    <xsl:text>    </xsl:text>
    <xsl:call-template name="nameAsClass">
      <xsl:with-param name="var" select="@name"/>
    </xsl:call-template>
    <xsl:text>(const </xsl:text>
    <xsl:call-template name="nameAsClass">
      <xsl:with-param name="var" select="@name"/>
    </xsl:call-template>
    <xsl:text>&amp; other) = default;&#xa;</xsl:text>

    <!-- Field Accessors -->
    <xsl:apply-templates select="int:field" mode="declare_accessors"/>
    <xsl:text>private:&#xa;</xsl:text>

    <!-- Private Members -->
    <xsl:apply-templates select="int:field" mode="declare_members"/>

    <!-- End of class -->
    <xsl:text>}&#xa;</xsl:text>

  </xsl:template>

  <xsl:template name="c_type">
    <xsl:param name="type"/>
    <xsl:choose>
      <xsl:when test="$type = 'integer'">
	<xsl:text>int</xsl:text>
      </xsl:when>
      <xsl:when test="$type = 'string'">
	<xsl:text>std::string</xsl:text>
      </xsl:when>
      <xsl:otherwise>
	<xsl:value-of select="$type"/>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
  
<!--
    <xsl:call-template name="setterName">
      <xsl:with-param name="var" select="'abc-def-ghi'"/>
    </xsl:call-template>
    <xsl:text>&#xa;</xsl:text>
    <xsl:call-template name="getterName">
      <xsl:with-param name="var" select="'abc-def-ghi'"/>
    </xsl:call-template>
    <xsl:text>(</xsl:text>
    <xsl:call-template name="parameterName">
      <xsl:with-param name="var" select="'one-two-three'"/>
    </xsl:call-template>
    <xsl:text>)</xsl:text>
    <xsl:text>&#xa;</xsl:text>
    <xsl:call-template name="nameAsMember">
      <xsl:with-param name="var" select="'abc-def-ghi'"/>
    </xsl:call-template>
    <xsl:text>&#xa;</xsl:text>
    <xsl:call-template name="nameAsClass">
      <xsl:with-param name="var" select="'abc-def-ghi'"/>
    </xsl:call-template>
    <xsl:text>&#xa;</xsl:text>
-->      
</xsl:stylesheet>
 
