<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="xs"
    version="2.0">
    <xsl:template name="entityHeader">
        <xsl:param name="entityTitle" select="'entity-title'"></xsl:param>
        <h1>
            <xsl:value-of select="$entityTitle"/><xsl:text> </xsl:text>
            <a href="{@xml:id||'.xml'}">
                <i class="bi bi-download fs-2" title="TEI/XML" visually-hidden="true">
                    <span class="visually-hidden">TEI/XML</span>
                </i>
            </a>
        </h1>
    </xsl:template>
</xsl:stylesheet>