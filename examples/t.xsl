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

    <xsl:text>#include &lt;string&gt;&#xa;</xsl:text>
    <xsl:text>#include &lt;optional&gt;&#xa;</xsl:text>
    <xsl:text>#include &lt;vector&gt;&#xa;</xsl:text>
    <xsl:text>#include &lt;map&gt;&#xa;</xsl:text>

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

  <!-- Enum types that convert seamlessly to strings -->
  <xsl:template match="int:field" mode="declare_inner_types">
    <xsl:if test="@type = 'enum'">
      <xsl:variable name="enumClassName">
	<xsl:call-template name="nameAsClass">
	  <xsl:with-param name="var" select="@name"/>
	</xsl:call-template>
      </xsl:variable>
      <xsl:text>&#xa;</xsl:text>
      <xsl:text>    class </xsl:text>
      <xsl:value-of select="$enumClassName"/>
      <xsl:text>Type{&#xa;</xsl:text>
      <xsl:text>    public:&#xa;</xsl:text>

      <xsl:text>        static std::optional&lt;</xsl:text>
      <xsl:value-of select="$enumClassName"/>
      <xsl:text>Type&gt; fromString(std::string);&#xa;</xsl:text>
      
      <xsl:text>        static std::string toString(</xsl:text>
      <xsl:value-of select="$enumClassName"/>
      <xsl:text>Type);&#xa;</xsl:text>
      
      <xsl:for-each select="int:enum">
	<xsl:if test="string-length(int:comment)">
	  <xsl:call-template name="c_comment">
	    <xsl:with-param name="text" select="int:comment"/>
	    <xsl:with-param name="indent" select="8"/>
	  </xsl:call-template>
	</xsl:if>
	<xsl:text>        const static </xsl:text>
	<xsl:value-of select="$enumClassName"/>
	<xsl:text>Type </xsl:text>
	<xsl:value-of select="@name"/>
	<xsl:text></xsl:text>
	<xsl:text>;&#xa;</xsl:text>
      </xsl:for-each>

      <xsl:text>    private:&#xa;</xsl:text>
      <xsl:text>        </xsl:text>
      <xsl:value-of select="$enumClassName"/>
      <xsl:text>Type(int pValue);&#xa;</xsl:text>
      <xsl:text>        int mValue;&#xa;</xsl:text>
      <xsl:text>    };&#xa;</xsl:text>
      <xsl:text>&#xa;</xsl:text>
    </xsl:if>
  </xsl:template>
  
  <xsl:template match="int:field" mode="define_inner_types">
    <xsl:param name="className"/>
    <xsl:if test="@type = 'enum'">
      <xsl:variable name="type">
	<xsl:call-template name="c_type">
	  <xsl:with-param name="name" select="@name"/>
	  <xsl:with-param name="type" select="@type"/>
	</xsl:call-template>
      </xsl:variable>
      <xsl:variable name="type_fq">
	<xsl:call-template name="c_type">
	  <xsl:with-param name="className" select="$className"/>
	  <xsl:with-param name="name" select="@name"/>
	  <xsl:with-param name="type" select="@type"/>
	</xsl:call-template>
      </xsl:variable>
      
      <xsl:value-of select="$type_fq"/>
      <xsl:text>::</xsl:text>
      <xsl:value-of select="$type"/>
      <xsl:text>(int pValue)&#xa;</xsl:text>
      <xsl:text>    : mValue(pValue)&#xa;</xsl:text>
      <xsl:text>    {}&#xa;</xsl:text>
      
      <xsl:text>&#xa;</xsl:text>
      <xsl:text>std::optional&lt;</xsl:text>
      <xsl:value-of select="$type_fq"/>
      <xsl:text>&gt; &#xa;</xsl:text>
      <xsl:value-of select="$type_fq"/>
      <xsl:text>::fromString(std::string pString)&#xa;</xsl:text>
      <xsl:text>{&#xa;</xsl:text>
      <xsl:text>    static const std::map&lt;std::string, int&gt; v ={&#xa;</xsl:text>
      <xsl:for-each select="int:enum">
	<xsl:text>        {"</xsl:text>
	<xsl:value-of select="@name"/>
	<xsl:text>", </xsl:text>
	<xsl:value-of select="@value"/>
	<xsl:text>}</xsl:text>
	<xsl:if test="position() != last()">
	  <xsl:text>,</xsl:text>
	</xsl:if>
	<xsl:text>&#xa;</xsl:text>
      </xsl:for-each>
      <xsl:text>    };&#xa;</xsl:text>
      <xsl:text>    const auto it = v.find(pString);&#xa;</xsl:text>
      <xsl:text>    if (it == v.end()) return std::optional&lt;</xsl:text><xsl:value-of select="$type"/><xsl:text>&gt;();&#xa;</xsl:text>
      <xsl:text>    return </xsl:text><xsl:value-of select="$type"/><xsl:text>(it->second);&#xa;</xsl:text>
      <xsl:text>}&#xa;</xsl:text>
      <xsl:text>&#xa;</xsl:text>
      <xsl:text>std::string &#xa;</xsl:text>
      <xsl:value-of select="$type_fq"/>
      <xsl:text>::toString(</xsl:text>
      <xsl:value-of select="$type_fq"/>
      <xsl:text> pValue)&#xa;</xsl:text>
      <xsl:text>{&#xa;</xsl:text>
      <xsl:text>    static const std::map&lt;int, std::string&gt; v ={&#xa;</xsl:text>
      <xsl:for-each select="int:enum">
	<xsl:text>        {</xsl:text>
	<xsl:value-of select="@value"/>
	<xsl:text>, "</xsl:text>
	<xsl:value-of select="@name"/>
	<xsl:text>"}</xsl:text>
	<xsl:if test="position() != last()">
	  <xsl:text>,</xsl:text>
	</xsl:if>
	<xsl:text>&#xa;</xsl:text>
      </xsl:for-each>
      <xsl:text>    };&#xa;</xsl:text>
      <xsl:text>    const auto it = v.find(pValue.mValue);&#xa;</xsl:text>
      <xsl:text>    if (it == v.end()) return std::string("");&#xa;</xsl:text>
      <xsl:text>    return it->second;&#xa;</xsl:text>
      <xsl:text>}&#xa;</xsl:text>
      <xsl:text>&#xa;</xsl:text>
    </xsl:if>
  </xsl:template>
  
  <xsl:template match="int:field" mode="declare_members">
    <!-- type mName -->
    <xsl:text>    </xsl:text>
    <xsl:call-template name="c_type">
      <xsl:with-param name="name" select="@name"/>
      <xsl:with-param name="type" select="@type"/>
    </xsl:call-template>
    <xsl:text> </xsl:text>
    <xsl:call-template name="memberName">
      <xsl:with-param name="var" select="@name"/>
    </xsl:call-template>
    <xsl:text>;&#xa;</xsl:text>
  </xsl:template>

  <xsl:template match="int:field" mode="declare_accessors">
    <!-- /* ... */ -->
    <xsl:call-template name="c_comment">
      <xsl:with-param name="text" select="int:comment"/>
      <xsl:with-param name="indent" select="4"/>
    </xsl:call-template>
    
    <!-- type & getXXX(void) const; -->
    <xsl:text>    const </xsl:text>
    <xsl:call-template name="c_type">
      <xsl:with-param name="name" select="@name"/>
      <xsl:with-param name="type" select="@type"/>
    </xsl:call-template>
    <xsl:text> &amp; </xsl:text>
    <xsl:call-template name="getterName">
      <xsl:with-param name="var" select="@name"/>
    </xsl:call-template>
    <xsl:text>(void) const;&#xa;</xsl:text>

    <!-- void setXXX(ttt pT); -->
    <xsl:text>    void </xsl:text>
    <xsl:call-template name="setterName">
      <xsl:with-param name="var" select="@name"/>
    </xsl:call-template>
    <xsl:text>(</xsl:text>
    <xsl:call-template name="c_type">
      <xsl:with-param name="name" select="@name"/>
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
	const type & Class::getX(void) const { return mX; }
    -->
    <xsl:param name="className" select="'default'"/>
    <xsl:text>const </xsl:text>
    <xsl:call-template name="c_type">
      <xsl:with-param name="className" select="$className"/>
      <xsl:with-param name="name" select="@name"/>
      <xsl:with-param name="type" select="@type"/>
    </xsl:call-template>
    <xsl:text> &amp; &#xa;</xsl:text>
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
      <xsl:with-param name="name" select="@name"/>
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
    <xsl:apply-templates select="int:field" mode="define_inner_types">
      <xsl:with-param name="className" select="$className"/>
    </xsl:apply-templates>
    <xsl:apply-templates select="int:field" mode="define_accessors">
      <xsl:with-param name="className" select="$className"/>
    </xsl:apply-templates>
  </xsl:template>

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
  
  <xsl:template name="c_comment">
    <xsl:param name="indent" select="0"/>
    <xsl:param name="text" select="''"/>

    <xsl:variable name="indenttxt">
      <xsl:call-template name="indent">
	<xsl:with-param name="indent" select="$indent"/>
      </xsl:call-template>
    </xsl:variable>

    <xsl:value-of select="$indenttxt"/>
    <xsl:text>/**&#xa;</xsl:text>
    <xsl:call-template name="wrap_lines">
      <xsl:with-param name="beforetext" select="''"/>
      <xsl:with-param name="aftertext" select="normalize-space($text)"/>
      <xsl:with-param name="eachline" select="concat($indenttxt, ' * ')"/>
    </xsl:call-template>
    <xsl:value-of select="$indenttxt"/>
    <xsl:text> */&#xa;</xsl:text>

  </xsl:template>
  
  <xsl:template match="int:data-type" mode="declare">
    <xsl:call-template name="c_comment">
      <xsl:with-param name="text" select="int:comment"/>
    </xsl:call-template>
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

    <!-- Type Definitions -->
    <xsl:apply-templates select="int:field" mode="declare_inner_types"/>
    
    <!-- Field Accessors -->
    <xsl:apply-templates select="int:field" mode="declare_accessors"/>
    <xsl:text>private:&#xa;</xsl:text>

    <!-- Private Members -->
    <xsl:apply-templates select="int:field" mode="declare_members"/>

    <!-- End of class -->
    <xsl:text>};&#xa;</xsl:text>

  </xsl:template>

  <xsl:template name="c_type">
    <xsl:param name="className" select="''"/>
    <xsl:param name="type"/>
    <xsl:param name="name"/>
    <xsl:choose>
      <xsl:when test="$type = 'integer'">
	<xsl:text>int</xsl:text>
      </xsl:when>
      <xsl:when test="$type = 'string'">
	<xsl:text>std::string</xsl:text>
      </xsl:when>
      <xsl:when test="$type = 'enum'">
	<xsl:if test="string-length($className) &gt; 0">
	  <xsl:value-of select="$className"/>
	  <xsl:text>::</xsl:text>
	</xsl:if>
	<xsl:call-template name="nameAsClass">
	  <xsl:with-param name="var" select="$name"/>
	</xsl:call-template>
	<xsl:text>Type</xsl:text>
      </xsl:when>
      <xsl:otherwise>
	<xsl:value-of select="$type"/>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
  
</xsl:stylesheet>
 
