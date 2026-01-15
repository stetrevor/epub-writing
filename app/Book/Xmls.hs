{-# LANGUAGE OverloadedStrings #-}
module Book.Xmls where
import Xml
import Prelude hiding (pi, head)
import Data.Text (Text)

containerXml :: Xml repr => repr Element
containerXml = doc $ element "container" .@ (attribute "version" .= value "1.0" # attribute "xmlns" .= value "urn:oasis:names:tc:opendocument:xmlns:container") .> element "rootfiles" .> element "rootfile" .@ (attribute "full-path" .= value "OEBPS/content.opf" # attribute "media-type" .= value "application/oebps-package+xml")

opf :: Xml repr => repr Element
opf = doc $ element "package" .@ attrs [("xmlns","http://www.idpf.org/2007/opf"),("unique-identifier", "bookid-3.3.0") ,("version", "3.3") , ("prefix", "rendition: http://www.idpf.org/vocab/rendition/# ibooks: http://vocabulary.itunes.apple.com/rdf/ibooks/vocabulary-extensions-1.0/") , ("xmlns:epub", "http://www.idpf.org/2007/ops") , ("xmlns:ibooks", "http://vocabulary.itunes.apple.com/rdf/ibooks/vocabulary-extensions-1.0/")]
    .> (md # mf # sp)
    where
      md, mf, sp :: Xml repr => repr Element
      md = element "metadata" .@ attrs [("xmlns:opf", "http://www.idpf.org/2007/opf"), ("xmlns:dc", "http://purl.org/dc/elements/1.1/")]
        .> (element "dc:title" .> string "Apple Books EPUB Example v3.3"
          # element "dc:identifier" .@ (attribute "id" .= value "bookid") .> string "0123456789"
          # element "dc:language" .> string "en"
          # element "meta" .@ (attribute "property" .= value "dcterms:modified") .> string "2024-05-01T01:00:00Z"
          # element "dc:rights" .> string "This book is copyrighted by Apple Inc and must not be shared."
          # element "dc:creator" .> string "Apple Inc."
          # element "meta" .@ (attribute "property" .= value "ibooks:version") .> string "3.3"
          # element "meta" .@ (attribute "property" .= value "ibooks:specified-fonts") .> string "true"
          # element "meta" .@ (attribute "cover" .= value "cover-image")
        )
      mf = element "manifest" .> (
        css "css-flo" "css/flowing.css"
        # css "css-cht" "css/balloon_data.css"
        # font "font-DrukWide" "fonts/DrukWide-Medium.ttf"
        # xhtml' "toc" "toc.xhtml" (attribute "properties" .= value "nav")
        # xhtmlih "cover" "cover.xhtml"
        # xhtml' "chapter1" "chapter1.xhtml" (attribute "properties" .= value "svg")
        # xhtmlih "chapter2" "chapter2.xhtml"
        # xhtmlih "end" "endnotes.xhtml"
        # xhtmlih "bib" "bibliography.xhtml"
        # xhtmlih "chart" "balloon_data.xhtml"
        # audio "aud1" "audio/Hot_Air_Audio.m4a"
        # video "vid1" "video/inflating-balloon.mp4"
        # pdf "pdf" "pdf/luftschiffahrt.pdf"
        # jpeg' "img1" "images/cover.jpg" (attribute "properties" .= value "cover-image")
        # jpeg "img2" "images/hot_air_balloon.jpg"
        # png "img3" "images/balloon_data.png"
        # png "img4" "images/inflating-poster-image.png"
        # png "img5" "images/luftschiffahrt-poster.png"
        # png "cover-image" "images/cover-image.png"
        )
      sp = element "spine" .> (
        itemref "cover"
        # itemref "chapter1"
        # itemref "chapter2"
        # itemref' "end" (attribute "linear" .= value "no")
        # itemref "bib"
        # itemref' "chart" (attribute "linear" .= value "no")
        )
      css i h = element "item" .@ (attribute "id" .= value i # attribute "href" .= value h # attribute "media-type" .= value "text/css")
      font i h = element "item" .@ (attribute "id" .= value i # attribute "href" .= value h # attribute "media-type" .= value "application/x-font-ttf")
      xhtmlih i h = element "item" .@ (attribute "id" .= value i # attribute "href" .= value h # attribute "media-type" .= value "application/xhtml+xml")
      xhtml' i h nvs = element "item" .@ (attribute "id" .= value i # attribute "href" .= value h # attribute "media-type" .= value "application/xhtml+xml" # nvs)
      audio i h = element "item" .@ (attribute "id" .= value i # attribute "href" .= value h # attribute "media-type" .= value "audio/mp4")
      video i h = element "item" .@ (attribute "id" .= value i # attribute "href" .= value h # attribute "media-type" .= value "video/mp4")
      pdf i h = element "item" .@ (attribute "id" .= value i # attribute "href" .= value h # attribute "media-type" .= value "application/pdf")
      jpeg i h = element "item" .@ (attribute "id" .= value i # attribute "href" .= value h # attribute "media-type" .= value "image/jpeg")
      jpeg' i h nvs = element "item" .@ (attribute "id" .= value i # attribute "href" .= value h # attribute "media-type" .= value "image/jpeg" # nvs)
      png i h = element "item" .@ (attribute "id" .= value i # attribute "href" .= value h # attribute "media-type" .= value "image/png")
      itemref i = element "itemref" .@ (attribute "idref" .= value i)
      itemref' i nvs = element "itemref" .@ (attribute "idref" .= value i # nvs)

tocXhtml :: Xml repr => repr Element
tocXhtml = doc $ html .> (head "Flowing Example" # b)
  where
    html = element "html" .@ (
      attribute "xmlns" .= value "http://www.w3.org/1999/xhtml"
      # attribute "xmlns:epub" .= value "http://www.idpf.org/2007/ops"
      # attribute "xmlns:ibooks" .= value "http://vocabulary.itunes.apple.com/rdf/ibooks/vocabulary-extensions-1.0"
      # attribute "epub:prefix" .= value "ibooks: http://vocabulary.itunes.apple.com/rdf/ibooks/vocabulary-extensions-1.0"
      )
    b = element "body" .> element "section" .> (
      element "header" .> element "h1" .> string "Table of Contents"
      # nav1
      # nav2
      # nav3
      )
    nav1 = nav "toc" .> element "ol" .> (
        lia "cover.xhtml" "Cover"
        # lia' "chapter1.xhtml" "A Guide to the EPUB Flowing Text Format" (element "ol" .> (
          liach1 "font-color" "Font Color"
          # liach1 "font-style" "Font Style"
          # liach1 "embedded-font" "Embedded"
          # liach1 "soft-hyphen" "Soft-hyphen"
          # liach1 "list" "Lists"
          # liach1 "pagebreak" "Page Break"
          # liach1 "styling" "Styling"
          # liach1 "links" "Links"
          # liach1 "side-bar" "Side-Bar"
          # liach1 "popup" "Popup Footnotes"
          # liach1 "svg" "SVG"
        ))
        # lia' "chapter2.xhtml" "Meida" (element "ol" .> (
          liach2 "image" "Large Image"
          # liach2 "audio" "Audio"
          # liach2 "video" "Video"
          # liach2 "pdf" "Embedded PDF"
          # liach2 "non-linear" "Non-linear Document"
          # liach2 "table" "Table"
        ))
        # lia "bibliography.xhtml" "Bibliography"
      )
    nav2 = nav "landmarks" .> (
      element "h1" .> string "Guide"
      # element "ol" .> (
        liat "ibooks:reader-start-page" "chapter1.xhtml" "Start Reading"
        # liat "cover" "cover.xhtml" "Cover"
        # liat "bodymatter" "chapter1.xhtml" "Chapter1"
        # liat "bibliography" "bibliography.xhtml" "Bibliography"
      ))
    nav3 = nav "page-list" .> (
        element "h1" .> string "Pages"
      # element "ol" .> (
        lia "cover.xhtml#coverpage" "cover"
        # liach1 "p01" "i"
        # liach1 "p02" "ii"
        # liach1 "p03" "iii"
        # liach1 "p04" "iv"
        # liach2 "p05" "5"
        # liach2 "p06" "6"
        # liach2 "p07" "7"
        # liach2 "p08" "8"
        # lia "endnotes.xhtml#p09" "notes"
        # lia "bibliography.xhtml#p10" "10"
      ))
    nav t = element "nav" .@ (attribute "epub:type" .= value t)
    lia hr s = element "li" .> element "a" .@ (attribute "href" .= value hr) .> string s
    liat t hr s = element "li" .> element "a" .@ (attribute "href" .= value hr # attribute "epub:type" .= value t) .> string s
    lia' hr s es = element "li" .> (
      element "a" .@ (attribute "href" .= value hr) .> string s
      # es
      )
    liach1 hr s = element "li" .> element "a" .@ (attribute "href" .= value ("chapter1.xhtml#" <> hr)) .> string s
    liach2 hr s = element "li" .> element "a" .@ (attribute "href" .= value ("chapter2.xhtml#" <> hr)) .> string s

coverXhtml :: Xml repr => repr Element
coverXhtml = tpl "Flowing example" (
  tci "body" "coverpage" "coverpage"
      .> tc "div" "titleContainer"
      .> (tis "h1" "title1a" "In the"
        # tis "h1" "title1b" "Flow"
        # tis "h2" "title2" "A design guide to flowing style EPUBs"
        # tis "h2" "title3" "Version 3.3"
        )
  )

chapter1Xhtml :: Xml repr => repr Element
chapter1Xhtml = tpl "A Guide to the EPUB Flowing Text Format" (
    element "body" .> tc "div" "chapter" .> (
      element "h1" .> pb "p01" .> string "A Guide to the EPUB Flowing Text Format"
      # p "This short guide was designed to serve as an example of a" # q "flowing" # string "style of book. It is, in essence, a book about how to make a book. A" # q "flowing" # string "book employs text that flows from page to page. This approach allows readers to change the text size to suit their needs. This manual contains examples of content and formatting supported by the flowing book format and guidance on how to implement these features. By unzipping this EPUB, you can look at the files that were used to build this book, and get an understanding of how it was created."
      # pci "quote" "font-color" "Your book can become more visually interesting simply by defining the style, color, size, and font of a single line of text."
      # tis "h3" "font-style" "Font Styles"
      # element "ul" .> (
        element "li" .> string "Normal"
        # tc "li" "italic" .> string "Italic"
        )
      # ts "h3" "Font Weights"
      # element "ul" .> (
        element "li" .> string "Normal"
        # tc "li" "bold" .> string "Bold"
        )
      # section (
        ts "h3" "System Fonts"
        # p "There are more than 60 font families in iOS that are available for your book to reference in the Apple Books app. These fonts are called system fonts. Here is an example of the system font \"Courier New\":"
        # pc "system-font example ibooks-use-specified-font" "The quick brown fox jumps over the lazy dog."
      )
      # section (
        ti "h3" "embedded-font" .> (
          pb "p02"
          # string "Embedded Fonts"
          )
        # p "If you have your own font that you want to use and you have the appropriate license for it, then you can embed that font in your book. Here is an example of an embedded font:"
        # pc "embedded-font example" "The quick brown fox jumps over the lazy dog."
      )
      # section (
        tis "h3" "soft-hyphen" "Soft Hyphens"
        # p "Soft hyphens define the logical breaking point in a long word. They are especially useful in long headings and in hyperlinks. For example:"
        # pc "indent-block" "How can you expect to use a long word such as " # q "super&#173;cali&#173;fragi&#173;listic&#173;expi&#173;ali&#173;docious" # string " in a sentence without it breaking a line or leaving an unacceptable amount of space after a premature line break?"
      )
      # section (
        tis "h3" "list" "Lists"
        # p "Lists are best created using the HTML list element. Both numbered and bulleted lists are supported."
      )
      # ts "h4" "Numbered List: Types of Balloons"
      # element "ol" .> (
        li "Hot Air"
        # li "Gas"
        # li "Helium"
        # li "Solar"
        # li "Hydrogen"
      )
      # ts "h4" "Bulleted List: Directors of Verne Adaptations"
      # element "ul" .> (
        li "Richard Oswald (1919)"
        # li "Michael Anderson (1956)"
        # li "Buzz Kulik (1989)"
        # li "Frank Coraci (2004)"
        # li "Samuel Tourneux (2021)"
        )
      # pb "p03"
      # section (
        tis "h3" "pagebreak" "Page Breakes"
        # p "Apple Books will always create a page break at the end of an XHTML document. If a page break is needed within a document, use the CSS page break property. Apple Books supports" # q "page-break-before" # string "and \"page-break-after\"."
        # pc "pagebreak" "A page break will occur after this sentence."
      )
      # tc "section" "heading-with-text styled" .> (
        tis "h3" "styling" "Styling"
        # p "Add styling to your book content by adding CSS in your document.  There are many types of styling that can be applied to the content in a book utilizing CSS styling rules.  For example, the first line of this paragraph is styled to be bold without calling out the line separately in the content."
        # pi' "indented" (string "It is possible to have a section of text indented when you want to call out something unique in the content.  This particular paragraph has an " # tcs "span" "italic" "'indented'" # string " class defined, and within the flowing.css additional margins are specified in the " # tcs "span" "italic" "'.chapter p.indented'" # string " selector." )
        )
      # pb "p04"
      # section (
        tis "h3" "links" "Links"
        # p "Links can take the reader to locations within the book or outside of the book.  You can:"
        )
      # element "ul" .> (
        li' (
          string "Link to a website like "
          # ahs "https://apple.com" "Apple"
          # string ", or "
          # ahs "https://authors.apple.com" "Apple Books for Authors")
        # li' (
          string "Add an email link, such as one that will open an email to "
          # ahs "mailto:ebookquery@apple.com?subject=Testing the mailto link" "Apple Books")
        # li' (
          string "Include a telephone number: "
          # ahs "tel:+1-888-555-5555" "1-888-555-5555")
        # li' (
          string "Jump to a book in Apple Books, such as "
          # ahs "https://books.apple.com/us/book/the-land-that-time-forgot/id499194834" "The Land That Time Forgot"
          )
        )
        # section (
          tis "h3" "side-bar" "Sidebars"
          # p "Sidebars are easily created using the CSS float property. The width of sidebars should be defined in % so that they can adjust to different screen sizes."
        )
        # section (
          tis "h3" "poup-up" "Pop-up Notes"
          # p' (string "This paragraph includes superscripts"
            # supihs "one" "endnotes.xhtml#one" "1"
            # string "associated with footnotes. When the reader selects the superscript, the corresponding note"
            # supihs "two" "endnotes.xhtml#two" "2"
            # string " will appear in a pop-up.")
        )
        # section (
          ts "h3" "Custom Text Paths"
          # p "An SVG path can be used to create custom text paths similar to the example below."
          # svgiwh "svg" "500px" "500px" (
            element "defs" .> element "path" .@ attrs [("id", "TextPath1"), ("d", "M 10 100 Q 100 10 200 100 T 450 100")]
            # element "text" .@ (attribute "font-size" .= value "14") .> element "textPath" .@ (attribute "xlink:href" .= value "#TextPath1") .> string "We'll search the clouds for a star to guide us as we float through the sky..."
          )
        )
      ))

chapter2Xhtml :: Xml repr => repr Element
chapter2Xhtml = tpl "Flowing Example" (element "body" .> tc "div" "chapter" .> (
    element "h1" .> (pb "p05" # string "Media")
    # p' (string "It is easy to enhance a book with images, audio, video, and PDFs. This chapter includes the supported media formats and demonstrates how to include them in a book. For full details on encoding media, please refer to the "
      # ahs "https://help.apple.com/itc/booksassetguide" "Apple Books Asset Guide.")
    # section (
        ts "h3" "Images"
        # p "Apple Books supports JPG, PNG, and GIF images. Apple Books will scale large images so that they fit on a page without clipping them at a page break. All images must be under 4 million pixels (the height multiplied by the width must be under 4 million)."
        # pb "p06"
        # element "figure" .> (
          imgisa "image" "images/hot_air_balloon.jpg" "This is a partial photo of a rainbow-colored hot air balloon, lit by sunlight against a cloudless blue sky"
          # ts "figcaption" "You can add captions to photos."
        )
      )
    # p' (tcs "span" "header" "Figures."
      # string " The above image is sized by applying a left and right margin to the containing figure. Sizing using relative units like percentage will ensure that the layout is flexible for different page sizes on different devices."
    )
    # section (
        tis "h3" "audio" "Audio"
        # p "Embed audio using the HTML audio element. The width of the audio element should be defined in relative units. Listen to the sound that a hot air balloon makes."
        # tnvs "audio" [("src", "audio/Hot_Air_Audio.m4a"), ("controls", "controls")]
      )
    # section (
        tis "h3" "video" "Video"
        # p "Embed video using the HTML video element."
        # tnvs "video" [("src", "video/inflating-balloon.mp4"), ("controls", "controls"), ("poster", "images/inflating-poster-image.png"), ("alt", "This is a video of the interior of a large, multicolored hot air balloon, partially inflated.")]
      )
    # section (
        ts "h3" "Non-linear Documents"
        # p "A non-linear document is content that is supplemental to the book and is outside of the linear reading flow. When a reader selects a link that leads to a non-linear document, the document opens in a separate window that overlays the book. Because the window is outside the flow of the book, it maintains its layout and formatting and can be panned and zoomed."
        # p "The following image is an example of a non-linear document. The image links to an HTML version of the chart."
        # tc "div" "image" .> (
          pb "p08"
          # ah "balloon_data.xhtml" (imgisa "non-linear" "images/balloon_data.png" "image links to a document about hot air balloon mass breakdown")
        )
      )
      # section (
        tc "h3" "title" .> (pb "p07" # string "Embedded PDF")
        # p "Embedded PDFs use a placeholder image wrapped with a standard anchor element to link to the PDF file. When the image is tapped, the PDF opens in a separate view where the reader can pan and zoom."
        # tc "div" "image" .> ah "pdf/luftschiffahrt.pdf" (imgisa "pdf" "images/luftschiffahrt-poster.png" "This is a hand-drawn collection of 13 different early flying machines, under the label Luftschiffahrt, which is the German word for aviation.")
      )
      # section (
        ts "h3" "Large Tables"
        # p "Apple Books will resize large tables to fit the width of the page. The reader can tap the table to open it into a view where they can zoom in on the table's cells."
        # tnvs "table" [("id", "table"), ("alt", "This is a chart showing the relative contribution of six items to the combined mass of a balloon. From highest to lowest, these consist of: hot air (79%), 5 passengers (10%), fuel tanks (5%), envelope (3%), basket (2%), and double burner (1%).")] .> (
          element "thread" .> tr (
            th "Component"
            # th "Pounds"
            # th "Kilograms"
            # th "Mass Fraction"
          )
          # element "tbody" .> (
            tr (
              element "td" .> (string "2,800 m" # sup' "3" # string " (100,000 cu ft) envelope")
              # td "250"
              # td "113.4"
              # td "3.3%")
            # tr (
              td "5-passenger basket"
              # td "140"
              # td "63.5"
              # td "1.9%"
            )
            # tr (
              td "Double burner"
              # td "50"
              # td "22.7"
              # td "0.7%"
            )
            # tr (
              td "3 76L (20 US gal) fuel tanks full of propane"
              # td "3x135 = 405"
              # td "183.7"
              # td "5.4%"
            )
            # tr (
              td "5 passengers"
              # td "5x150 = 750"
              # td "340.2"
              # td "10%"
            )
            # tr (
              td "Subtotal"
              # td "1595"
              # td "723.5"
              # td "21.2%"
            )
            # tr (
              element "td" .> (string "2,800 m" # sup' "3" # string " (100,000 cu ft) of heated air")
              # td "5922"
              # td "2686.2"
              # td "78.8%")
          )
          # element "tfoot" .> (
            tr (
              td "Total"
              # td "(3.76 tons) 7517"
              # td "3409.7"
              # td "100.0%")
          )
        )
      )
  )
  )

endnotesXhtml :: Xml repr => repr Element
endnotesXhtml = tpl "Flowing Example" (
  element "body" .> tc "div" "endnotes" .> (
    element "h1" .> (pb "p09" # string "Endnotes")
    # element "ol" .> (
      li' (aside "one" "Nulla elit est, scelerisque id accumsan ut, iaculis et neque.")
      # li' (aside "two" "Fusce tellus lacus, vestibulum a imperdiet non, aliquet eget purus.")
    )
  )
  )

bibliographyXhtml :: Xml repr => repr Element
bibliographyXhtml = tpl "Flowing Example" (
  element "body" .> tc "div" "bibliography" .> (
    ti "a" "p10"
    # ts "h1" "Bibliography"
    # p' (element "span" .> (string "Phasellus, Rutrum. " # tc "span" "italic" .> ts "span" "Convallis Laoreet., 1962–1972." # string " New York: Publisher, 1989."))
    # p' (element "span" .> (string "Pellentesque, Habitant. " # q "Vestibulum Ornare Lectus ac Tortor." # tc "span" "italic" .> ts "span" "Mauris Tortor Metus" # string " 20 (June 1967)."))
  )
  )

balloon_dataXhtml :: Xml repr => repr Element
balloon_dataXhtml = tpl "Flowing Example" (
  element "body" .> tc "div" "chapter" .> (
    tnvs "img" [("class", "leftImage"), ("src", "images/balloon_data.png"), ("alt", "Hot air balloon mass breakdown image")]
    # p "Despite its seeming simplicity, a traditional hot air balloon consists of numerous distinct components that work together in perfect harmony to keep it aloft and under control. The vast majority of a balloon's volume is, indeed, hot air. That buoyancy counterbalances the weight of the passengers, here by a roughly eight-to-one ratio — the maximum of five people equaling ten percent of the overall weight. The basket that holds them amounts to the equivalent of one additional passenger. Half the weight of the passengers combined is required for the requisite fuel. The air is heated by a double burner, the smallest of all the components. And finally, there is the envelope itself." # q "envelope" # string "being the term for the fabric that contains the hot air."
  )
  )

aside :: Xml repr => Text -> Text -> repr Element
aside i s = element "aside" .@ attrs [("id", i), ("epub:type", "footnote")] .> string s

tpl :: Xml repr => Text -> repr Element -> repr Element
tpl t e = doc $ xhtml .> (
  head t
  # e)

tr :: Xml repr => repr Element -> repr Element
tr e = element "tr" .> e

th :: Xml repr => Text -> repr Element
th = ts "th"

td :: Xml repr => Text -> repr Element
td = ts "td"

sup' :: Xml repr => Text -> repr Element
sup' = ts "sup"

section :: Xml repr => repr Element -> repr Element
section e = tc "section" "heading-with-text" .> e

imgisa :: Xml repr => Text -> Text -> Text -> repr Element
imgisa i s a = element "img" .@ attrs [("id", i), ("src", s), ("alt", a)]

svgiwh :: Xml repr => Text -> Text -> Text -> repr Element -> repr Element
svgiwh i w h e = element "svg" .@ attrs [("id", i), ("width", w), ("height", h), ("xmlns", "http://www.w3.org/2000/svg"), ("xmlns:xlink", "http://www.w3.org/1999/xlink")] .> e

supihs :: Xml repr => Text -> Text -> Text -> repr Element
supihs i h s = element "sup" .> element "a" .@ attrs [("epub:type", "noteref"), ("href", h), ("id", i)] .> string s

xhtml :: Xml repr => repr Element
xhtml = element "html" .@ attrs [("xmlns", "http://www.w3.org/1999/xhtml"), ("xmlns:epub", "http://www.idpf.org/2007/ops")]

head :: Xml repr => Text -> repr Element
head t = element "head" .> (element "title" .> string t # link)

link :: Xml repr => repr Element
link = element "link" .@ (
  attribute "rel" .= value "stylesheet"
  # attribute "href" .= value "css/flowing.css"
  # attribute "type" .= value "text/css"
  )

ti :: Xml repr => Text -> Text -> repr Element
ti n i = element n .@ attrs [("id", i)]

tnvs :: Xml repr => Text -> [(Text, Text)] -> repr Element
tnvs n nvs = element n .@ attrs nvs

pb :: Xml repr => Text -> repr Element
pb i = element "span" .@ attrs [("id", i), ("epub:type", "pagebreak")]
tc :: Xml repr => Text -> Text -> repr Element
tc n c = element n .@ attrs [("class", c)]

tci :: Xml repr => Text -> Text -> Text -> repr Element
tci n c i = element n .@ attrs [("class", c), ("id", i)]

attrs :: Xml repr => [(Text {- attribute -}, Text {- value -})] -> repr Attribution
attrs = foldr (#) empty . map (\(a, v) -> attribute a .= value v)

q :: Xml repr => Text -> repr Element
q s = element "q" .> string s

p :: Xml repr => Text -> repr Element
p s = element "p" .> string s

p' :: Xml repr => repr Element -> repr Element
p' e = element "p" .> e

pc :: Xml repr => Text -> Text -> repr Element
pc c s = tc "p" c .> string s

pi :: Xml repr => Text -> Text -> repr Element
pi i s = ti "p" i .> string s

pi' :: Xml repr => Text -> repr Element -> repr Element
pi' i e = ti "p" i .> e

pci :: Xml repr => Text -> Text -> Text -> repr Element
pci c i s = tci "p" c i .> string s

tis :: Xml repr => Text -> Text -> Text -> repr Element
tis n i s = ti n i .> string s

tcs :: Xml repr => Text -> Text -> Text -> repr Element
tcs n c s = tc n c .> string s

ts :: Xml repr => Text -> Text -> repr Element
ts n s = element n .> string s

li :: Xml repr => Text -> repr Element
li = ts "li"

li' :: Xml repr => repr Element -> repr Element
li' e = element "li" .> e

ahs :: Xml repr => Text -> Text -> repr Element
ahs h s = element "a" .@ (attribute "href" .= value h) .> string s

ah :: Xml repr => Text -> repr Element -> repr Element
ah h e = element "a" .@ (attribute "href" .= value h) .> e
