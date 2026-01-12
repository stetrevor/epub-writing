module Book where
import Xml
import Prelude hiding (head)

containerXml :: Xml repr => repr Element
containerXml = doc $ element "container" .@ (attribute "version" .= value "1.0" # attribute "xmlns" .= value "urn:oasis:names:tc:opendocument:xmlns:container") .> element "rootfiles" .> element "rootfile" .@ (attribute "full-path" .= value "OEBPS/content.opf" # attribute "media-type" .= value "application/oebps-package+xml")

opf :: Xml repr => repr Element
opf = doc $ element "package" .@ attrs [("xmlns","http://www.idpf.org/2007/opf"),("unique-identifier", "bookid-3.3.0") ,("version", "3.3") , ("prefix", "rendition: http://www.idpf.org/vocab/rendition/# ibooks: http://vocabulary.itunes.apple.com/rdf/ibooks/vocabulary-extensions-1.0/") , ("xmlns:epub", "http://www.idpf.org/2007/ops") , ("xmlns:ibooks", "http://vocabulary.itunes.apple.com/rdf/ibooks/vocabulary-extensions-1.0/")]
    .> (md # mf # sp)
    where
      md, mf, sp :: Xml repr => repr Element
      md = element "metadata" .@ attrs [("xmlns:opf", "http://www.idpf.org/2007/opf"), ("xmlns:dc", "http://purl.org/dc/elements/1.1/")]
        .> (element "dc:title" .> string "Apple Books EPUB Example v3.3"
          # element "dc:identifier" .@ (attribute "id" .= value "bookid") .> string "012345678"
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
        # xhtml "cover" "cover.xhtml"
        # xhtml' "chapter1" "chapter1.xhtml" (attribute "properties" .= value "svg")
        # xhtml "chapter2" "chapter2.xhtml"
        # xhtml "end" "endnotes.xhtml"
        # xhtml "bib" "bibliography.xhtml"
        # xhtml "chart" "balloon_data.xhtml"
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
      xhtml i h = element "item" .@ (attribute "id" .= value i # attribute "href" .= value h # attribute "media-type" .= value "xhtml+xml")
      xhtml' i h nvs = element "item" .@ (attribute "id" .= value i # attribute "href" .= value h # attribute "media-type" .= value "xhtml+xml" # nvs)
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
    liach1 hr s = element "li" .> element "a" .@ (attribute "href" .= value ("chapter1.xhtml#" ++ hr)) .> string s
    liach2 hr s = element "li" .> element "a" .@ (attribute "href" .= value ("chapter2.xhtml#" ++ hr)) .> string s

coverXhtml :: Xml repr => repr Element
coverXhtml = doc $ xhtml .> (head "Flowing example" # b)
  where
    b = tci "body" "coverpage" "coverpage"
      .> tc "div" "titleContainer"
      .> (h "h1" "title1a" "In the"
        # h "h1" "title1b" "Flow"
        # h "h2" "title2" "A design guide to flowing style EPUBs"
        # h "h2" "title3" "Version 3.3"
        )
    h n i s = ti n i .> string s
    ti n i = element n .@ attrs [("id", i)]
    tc n c = element n .@ attrs [("class", c)]
    tci n c i = element n .@ attrs [("class", c), ("id", i)]

xhtml :: Xml repr => repr Element
xhtml = element "html" .@ attrs [("xmlns", "http://www.w3.org/1999/xhtml"), ("xmlns:epub", "http://www.idpf.org/2007/ops")]

head :: Xml repr => String -> repr Element
head t = element "head" .> (element "title" .> string t # link)

link :: Xml repr => repr Element
link = element "link" .@ (
  attribute "rel" .= value "stylesheet"
  # attribute "href" .= value "css/flowing.css"
  # attribute "type" .= value "text/css"
  )

attrs :: Xml repr => [(String {- attribute -}, String {- value -})] -> repr Attribution
attrs = foldr1 (#) . map (\(a, v) -> attribute a .= value v)
