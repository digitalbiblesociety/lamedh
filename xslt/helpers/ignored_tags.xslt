<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="verse[@eid]|optbreak|figure|char[@style='fr']|chapter|periph|para[@style='ide']|para[@style='toc1']|para[@style='toc2']|para[@style='toc3']|para[@style='h']|para[@style='rem']" />
<!--
    The introduction template prints the introduction paragraphs that come
    before a book's first chapter. One inside a chapter (\iex bridge text) can
    hold verses, and the para template prints it.
-->
<xsl:template match="para[@style=(
        'imt','imt1','imt2','imt3','imt4','imte',
        'is','is1','is2','is3','is4',
        'iq','iq1','iq2','iq3','iq4',
        'ili','ili1','ili2','ili3','ili4',
        'iot','io','io1','io2','io3','io4',
        'ip','ipi','im','imi','ipq','imq','ipr','ib','iex','ie')]
    [not(preceding-sibling::*[self::book or self::chapter][1][self::chapter])]" />
<xsl:template match="para[@style='mt']|para[@style='mt1']|para[@style='mt2']|para[@style='mt3']" />

</xsl:stylesheet>
