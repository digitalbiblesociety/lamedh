<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <!--
        Interior page geometry, from the Lulu Book Creation Guide trim table.

        total_width/total_height are the FINISHED TRIM size, with no bleed.
        The interiors are text only: nothing runs to the edge of the page, so
        every vendor accepts a file at trim size and adds its own bleed. That
        also makes one file valid at Lulu, KDP and IngramSpark at once, which
        a bleed-inclusive file cannot be: Lulu carries bleed on all four
        edges, while KDP and IngramSpark require the binding edge to be the
        trim edge and reject anything wider.

        border is the outer (head, foot, fore-edge) margin from the trim edge.
        Every vendor asks for at least 0.5in / 12.7mm.

        The inner_margin_* attributes are Lulu's "recommended total inside
        margin" for each page-count band, also measured from the trim edge:

            under 61 pages   13mm   0.5in
            61 to 150        16mm   0.625in
            151 to 400       25mm   1in
            401 to 600       29mm   1.125in
            over 600         32mm   1.25in

        Lulu's inside margins are the largest of the three vendors at every
        page count, so a book built to them satisfies KDP and IngramSpark too.
        custom-print-styles.xslt reads these to set margin-inside.
    -->

    <xsl:variable name="trims" as="element()*">

        <!-- Lulu trim catalogue -->

        <trim variation="lulu_pocketbook"
              total_width="107.95"
              total_height="174.625"
              border="12.7"
              inner_margin_60="13"
              inner_margin_150="16"
              inner_margin_400="25"
              inner_margin_600="29"
              inner_margin_max="32" />

        <trim variation="novella"
              total_width="127"
              total_height="203.2"
              border="12.7"
              inner_margin_60="13"
              inner_margin_150="16"
              inner_margin_400="25"
              inner_margin_600="29"
              inner_margin_max="32" />

        <trim variation="digest"
              total_width="139.7"
              total_height="215.9"
              border="12.7"
              inner_margin_60="13"
              inner_margin_150="16"
              inner_margin_400="25"
              inner_margin_600="29"
              inner_margin_max="32" />

        <trim variation="a5"
              total_width="148"
              total_height="210"
              border="12.7"
              inner_margin_60="13"
              inner_margin_150="16"
              inner_margin_400="25"
              inner_margin_600="29"
              inner_margin_max="32" />

        <trim variation="royal"
              total_width="156"
              total_height="234"
              border="12.7"
              inner_margin_60="13"
              inner_margin_150="16"
              inner_margin_400="25"
              inner_margin_600="29"
              inner_margin_max="32" />

        <trim variation="us_trade"
              total_width="152.4"
              total_height="228.6"
              border="12.7"
              inner_margin_60="13"
              inner_margin_150="16"
              inner_margin_400="25"
              inner_margin_600="29"
              inner_margin_max="32" />

        <trim variation="comic_book"
              total_width="168.275"
              total_height="260.35"
              border="12.7"
              inner_margin_60="13"
              inner_margin_150="16"
              inner_margin_400="25"
              inner_margin_600="29"
              inner_margin_max="32" />

        <trim variation="executive"
              total_width="177.8"
              total_height="254"
              border="12.7"
              inner_margin_60="13"
              inner_margin_150="16"
              inner_margin_400="25"
              inner_margin_600="29"
              inner_margin_max="32" />

        <trim variation="crown_quarto"
              total_width="189"
              total_height="246"
              border="12.7"
              inner_margin_60="13"
              inner_margin_150="16"
              inner_margin_400="25"
              inner_margin_600="29"
              inner_margin_max="32" />

        <trim variation="small_square"
              total_width="190.5"
              total_height="190.5"
              border="12.7"
              inner_margin_60="13"
              inner_margin_150="16"
              inner_margin_400="25"
              inner_margin_600="29"
              inner_margin_max="32" />

        <trim variation="a4"
              total_width="210"
              total_height="297"
              border="12.7"
              inner_margin_60="13"
              inner_margin_150="16"
              inner_margin_400="25"
              inner_margin_600="29"
              inner_margin_max="32" />

        <trim variation="square"
              total_width="215.9"
              total_height="215.9"
              border="12.7"
              inner_margin_60="13"
              inner_margin_150="16"
              inner_margin_400="25"
              inner_margin_600="29"
              inner_margin_max="32" />

        <trim variation="us_letter"
              total_width="215.9"
              total_height="279.4"
              border="12.7"
              inner_margin_60="13"
              inner_margin_150="16"
              inner_margin_400="25"
              inner_margin_600="29"
              inner_margin_max="32" />

        <trim variation="small_landscape"
              total_width="228.6"
              total_height="177.8"
              border="12.7"
              inner_margin_60="13"
              inner_margin_150="16"
              inner_margin_400="25"
              inner_margin_600="29"
              inner_margin_max="32" />

        <trim variation="us_letter_landscape"
              total_width="279.4"
              total_height="215.9"
              border="12.7"
              inner_margin_60="13"
              inner_margin_150="16"
              inner_margin_400="25"
              inner_margin_600="29"
              inner_margin_max="32" />

        <trim variation="a4_landscape"
              total_width="297"
              total_height="210"
              border="12.7"
              inner_margin_60="13"
              inner_margin_150="16"
              inner_margin_400="25"
              inner_margin_600="29"
              inner_margin_max="32" />

        <!-- Non-Lulu sizes already in use in the corpus -->

        <trim variation="web"
              total_width="190.5"
              total_height="273.05"
              border="12.7"
              inner_margin_60="13"
              inner_margin_150="16"
              inner_margin_400="25"
              inner_margin_600="29"
              inner_margin_max="32" />

        <trim variation="custom_print_small"
              total_width="124"
              total_height="199"
              border="12.7"
              inner_margin_60="13"
              inner_margin_150="16"
              inner_margin_400="25"
              inner_margin_600="29"
              inner_margin_max="32" />

        <trim variation="custom_print_large"
              total_width="174"
              total_height="244"
              border="12.7"
              inner_margin_60="13"
              inner_margin_150="16"
              inner_margin_400="25"
              inner_margin_600="29"
              inner_margin_max="32" />

    </xsl:variable>

</xsl:stylesheet>
