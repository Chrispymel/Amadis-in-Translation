<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    xpath-default-namespace="http://www.tei-c.org/ns/1.0" xmlns="http://www.w3.org/1999/xhtml"
    exclude-result-prefixes="xs math" version="3.0">

    <xsl:output method="xhtml" html-version="5" omit-xml-declaration="yes" include-content-type="no"
        indent="yes"/>

    <!--<xsl:variable name="Montalvo" as="document-node()+"
        select="collection('../XMLandSchemas/Montalvo/?select=*.xml')"/>

    <xsl:variable name="Southey" as="document-node()+"
        select="collection('../XMLandSchemas/Southey/?select=*.xml')"/>-->

    <xsl:variable name="Montalvo" as="document-node()"
        select="doc('../XMLandSchemas/Montalvo/Montalvo_Amadis_1547_0.xml')"/>

    <xsl:variable name="Southey" as="document-node()"
        select="doc('../XMLandSchemas/Southey/Southey_Amadis_1803_1.xml')"/>

    <xsl:template match="/">
        <xsl:result-document href="../docs/rv/rv-southey.html">
            <html>
                <head>
                    <title>Southey’s Translation and Montalvo’s Amadís de Gaula</title>
                    <link rel="stylesheet" href="rv.css"/>
                </head>

                <body>
                    <h1>Southey’s Translation and Montalvo’s Amadís de Gaula</h1>

                    <main>
                        <!-- Southey sets the stage for this reading view -->

                        <xsl:for-each select="$Southey">
                            <div class="capitulo">
                                <xsl:apply-templates select="descendant::body/div"/>
                            </div>
                        </xsl:for-each>
                    </main>
                </body>
            </html>
        </xsl:result-document>
    </xsl:template>


    <xsl:template match="div/head">
        <h2>
            <xsl:apply-templates/>
        </h2>
    </xsl:template>


    <xsl:template match="argument">
        <section class="argument">
            <xsl:apply-templates/>
        </section>
    </xsl:template>


    <xsl:template match="p[not(ancestor::p)] | p[s]">
        <div class="paragraph">
            <xsl:choose>
                <xsl:when test="s">
                    <xsl:apply-templates/>
                </xsl:when>
                <xsl:otherwise>
                    <section class="unmarked">
                        <xsl:apply-templates/>
                    </section>
                </xsl:otherwise>
            </xsl:choose>
        </div>
    </xsl:template>


    <xsl:template match="p[ancestor::p][not(s)]">
        <span class="nestedP">
            <xsl:apply-templates/>
        </span>
    </xsl:template>


    <xsl:template match="s">
        <section>
            <xsl:attribute name="class">
                <xsl:text>clause</xsl:text>

                <xsl:if test="descendant::milestone[@unit = 'said'][@ana = 'start']">
                    <xsl:text> dialogue</xsl:text>
                </xsl:if>
            </xsl:attribute>

            <xsl:apply-templates select="anchor[@ana = 'start']"/>
        </section>
    </xsl:template>


    <xsl:template match="anchor[@ana = 'start']">

        <xsl:variable name="montalvo-id" select="substring-after(@corresp, '#')"/>

        <xsl:variable name="montalvo-clause" select="$Montalvo//*[@xml:id = $montalvo-id]"/>

        <span class="southey-reference">

            <span class="locus-id">
                <xsl:value-of select="$montalvo-id"/>
            </span>

            <xsl:choose>

                <xsl:when test="
                        not(following-sibling::node()
                        [. &lt;&lt; current()/following-sibling::anchor[@ana = 'end'][1]]
                        [normalize-space()])">

                    <span class="omission" title="{normalize-space(string($montalvo-clause))}"> </span>

                </xsl:when>

                <xsl:otherwise>

                    <span class="southeyText" title="{normalize-space(string($montalvo-clause))}">

                        <xsl:apply-templates select="
                                following-sibling::node()
                                [. &lt;&lt; current()/following-sibling::anchor[@ana = 'end'][1]]"
                            mode="segment"/>

                    </span>

                </xsl:otherwise>

            </xsl:choose>

        </span>

    </xsl:template>


    <xsl:template match="persName" mode="segment">
        <span class="person">
            <xsl:apply-templates mode="segment"/>
        </span>
    </xsl:template>

</xsl:stylesheet>
