<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template name="header_styles">
    <xsl:variable name="font_family">
        <xsl:value-of select="concat('&quot;', $metadata/data/pod/font, '&quot;')" />
        <xsl:for-each select="$metadata/data/pod/font_fallback">
            <xsl:value-of select="concat(', &quot;fallback ', ., '&quot;')" />
        </xsl:for-each>
        <xsl:text>, serif</xsl:text>
    </xsl:variable>
    <link href="../../css/reset.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/toc.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/introduction.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/hyphenations.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/chapters-verses.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/titles-headings-labels.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/paragraphs.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/poetry.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/characters.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/lists.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/note.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/page.css" rel="stylesheet" type="text/css" />

    <link href="../../css/print/page/page-arabic.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/page/page-armenian.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/page/page-bengali.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/page/page-cjk.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/page/page-coptic.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/page/page-devanagari.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/page/page-ethiopic.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/page/page-georgian.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/page/page-gujarati.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/page/page-gurmukhi.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/page/page-hebrew.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/page/page-kannada.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/page/page-lao.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/page/page-malayalam.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/page/page-mongolian.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/page/page-myanmar.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/page/page-oriya.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/page/page-tamil.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/page/page-telugu.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/page/page-thai.css" rel="stylesheet" type="text/css" />
    <link href="../../css/print/page/page-tibetan.css" rel="stylesheet" type="text/css" />


    <meta name="page_count" content="{$page_count}" />
    <style>
        <!--
            Page geometry and the binding gutter.

            size is the finished trim, with no bleed: the interiors carry
            nothing that runs to the edge, so each vendor adds its own bleed
            and one file serves Lulu, KDP and IngramSpark.

            margin-inside/margin-outside are Prince properties on @page itself:
            Prince mirrors them for left and right pages. They must not be put
            inside a margin-box at-rule. Prince's margin boxes are @top-left,
            @top-center, @bottom-center and so on; there is no @left or @right
            box, so a rule nested in one is discarded along with everything in
            it, and the book prints with no gutter at all.

            The inside values come from interior-trims.xslt and are Lulu's
            recommended total inside margin for the page count, the largest of
            the three vendors' requirements at every band.
        -->
        @page {
            size: <xsl:value-of select="if ($page_width != '') then $page_width else $dimensions/@total_width" />mm <xsl:value-of select="if ($page_height != '') then $page_height else $dimensions/@total_height" />mm;

            <!--
                The running head and folio sit in the top/bottom margin boxes,
                outside the text block, and the vendor safety margin applies to
                them too: a header 0.25in from the trim edge fails the same
                0.5in rule body text does. css/print/page.css holds them 0.5in
                clear of the edge, so the page margin has to be deep enough to
                contain that clearance plus the line itself plus its gap.
            -->
            margin-top: <xsl:value-of select="if ($margin_top != '') then $margin_top else $dimensions/@border + 8" />mm;
            margin-bottom: <xsl:value-of select="if ($margin_bottom != '') then $margin_bottom else $dimensions/@border + 8" />mm;
            margin-outside: <xsl:value-of select="if ($margin_outside != '') then $margin_outside else $dimensions/@border" />mm;
            <xsl:choose>
                <xsl:when test="$margin_inside != ''">
                    margin-inside: <xsl:value-of select="$margin_inside" />mm;
                </xsl:when>
                <xsl:when test="$web = 'true'">
                    <!-- Screen: no spine, so the inside margin matches the outside. -->
                    margin-inside: <xsl:value-of select="$dimensions/@border" />mm;
                </xsl:when>
                <xsl:when test="$page_count &lt;= 60">
                    margin-inside: <xsl:value-of select="$dimensions/@inner_margin_60" />mm;
                </xsl:when>
                <xsl:when test="$page_count &lt;= 150">
                    margin-inside: <xsl:value-of select="$dimensions/@inner_margin_150" />mm;
                </xsl:when>
                <xsl:when test="$page_count &lt;= 400">
                    margin-inside: <xsl:value-of select="$dimensions/@inner_margin_400" />mm;
                </xsl:when>
                <xsl:when test="$page_count &lt;= 600">
                    margin-inside: <xsl:value-of select="$dimensions/@inner_margin_600" />mm;
                </xsl:when>
                <xsl:otherwise>
                    margin-inside: <xsl:value-of select="$dimensions/@inner_margin_max" />mm;
                </xsl:otherwise>
            </xsl:choose>

            @top-right {
                font-family: <xsl:value-of select="$font_family" />;
                font-weight: bold;
            }
            @top-left {
                font-family: <xsl:value-of select="$font_family" />;
                font-weight: bold;
            }
            @bottom-center {
                font-family: <xsl:value-of select="$font_family" />;
            }
        }
        .scripture-content {
        <xsl:if test="$metadata/data/pod/justified = 1">
            text-align: justify!important;
        </xsl:if>
        <xsl:if test="$metadata/data/pod/line_height">
            line-height: <xsl:value-of select="$metadata/data/pod/line_height" />!important;
        </xsl:if>
        <xsl:if test="$metadata/data/pod/columns = 1">
            columns: 1!important;
        </xsl:if>
        <xsl:if test="$metadata/data/pod/orphans">
            orphans:<xsl:value-of select="$metadata/data/pod/orphans" />!important;
        </xsl:if>
        <xsl:if test="$metadata/data/pod/widows">
            widows:<xsl:value-of select="$metadata/data/pod/widows" />!important;
        </xsl:if>
        }
        .chapter {
        <xsl:choose>
            <xsl:when test="$metadata/data/pod/font_size">
                font-size: <xsl:value-of select="$metadata/data/pod/font_size" />pt!important;
            </xsl:when>
            <xsl:otherwise>
                font-size: 12pt!important;
            </xsl:otherwise>
        </xsl:choose>
        }
        <xsl:value-of select="$metadata/data/pod/custom_styles" />
    </style>
    <meta name="font_size" content="{$metadata/data/pod/font_size}" />
    <meta name="font_value" content="{$metadata/data/pod/font}" />
    <!--
        font_dir is an absolute file:// URL supplied by the converter. A
        relative src resolves against wherever the intermediate HTML sits, and
        when it misses, Prince substitutes a system font of a similar family
        name rather than reporting an error: Latin books came out in the wrong
        face, and Tibetan, Syriac and Devanagari ones came out as empty boxes.
        The relative path is kept only for callers that don't supply font_dir.
    -->
    <xsl:variable name="font_dir">
        <xsl:choose>
            <xsl:when test="$metadata/data/pod/font_dir">
                <xsl:value-of select="$metadata/data/pod/font_dir" />
            </xsl:when>
            <xsl:otherwise>../../../_/assets/fonts/</xsl:otherwise>
        </xsl:choose>
    </xsl:variable>
    <xsl:choose>
        <xsl:when test="$metadata/data/pod/font">
            <meta name="custom_font" content="{$metadata/data/pod/font}" />
            <style>
                @font-face {
                    font-family: "<xsl:value-of select="$metadata/data/pod/font" />";
                    src: url("<xsl:value-of select="concat($font_dir, $metadata/data/pod/font)" />") format("<xsl:value-of select="$metadata/data/pod/font_format" />");
                }
                <!-- Without a bold file of its own, Prince emboldens the regular face. -->
                <xsl:if test="$metadata/data/pod/font_bold != '' and $metadata/data/pod/font_bold != $metadata/data/pod/font">
                @font-face {
                    font-family: "<xsl:value-of select="$metadata/data/pod/font" />";
                    src: url("<xsl:value-of select="concat($font_dir, $metadata/data/pod/font_bold)" />") format("<xsl:value-of select="$metadata/data/pod/font_format" />");
                    font-weight: bold;
                }
                </xsl:if>
                <xsl:for-each select="$metadata/data/pod/font_fallback">
                @font-face {
                    font-family: "fallback <xsl:value-of select="." />";
                    src: url("<xsl:value-of select="concat($font_dir, .)" />");
                }
                </xsl:for-each>
                * {
                    font-family: <xsl:value-of select="$font_family" />;
                }
            </style>
        </xsl:when>
        <xsl:otherwise>
            <meta name="default_font" content="Charis-SIL" />
            <style>
                @font-face {
                    font-family: "CharisSIL-R";
                    src: url("<xsl:value-of select="concat($font_dir, 'CharisSIL-R.ttf')" />") format("truetype");
                }

                * {
                    font-family: 'CharisSIL-R', serif;
                }
            </style>
        </xsl:otherwise>
    </xsl:choose>
</xsl:template>
</xsl:stylesheet>
