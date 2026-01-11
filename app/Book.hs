module Book where
import Xml

-- Those are the visible interfaces
-- book :: (Epub repr, Styles repr, Xhtml repr, Base repr) => repr
-- book = epub "assets" $ (opf md mf sp) # containerXml
--   where
--     md :: (Epub repr, Base repr) => repr
--     md = metadata .foldr1 (#) $ [
--         Epub.title "Apple Books EPUB Example v3.3"
--       , language "en" , identifier "012345678" 
--       , modified "2024-05-01T01:00:00Z"
--       , creator "Apple Inc."
--       , rights "This book is copyrighted by Apple Inc and must not be shared."]
--     mf :: (Epub repr, Styles repr, Xhtml repr, Base repr) => repr
--     mf = manifest . foldr1 (#) $ [
--         mitem "text/css" "css-flo" "css/flowing.css" flowing
--       , mitem "text/css" "css-cht" "css/balloon_data.css" $ bd
--       , mitemp "nav" "application/xhtml+xml" "toc" "toc.xhtml" $ tocf
--       , mitem "application/x-font-ttf" "font-DrukWide" "fonts/DrukWide-Medium.ttf" empty
--       , mitem "application/xhtml+xml" "cover" "cover.xhtml" coverf
--       , mitemp "svg" "application/xhtml+xml" "chapter1" "chapter1.xhtml" chapter1
--       , mitem "application/xhtml+xml" "chapter2" "chapter2.xhtml" chapter2
--       , mitem "application/xhtml+xml" "bib" "bibliography.xhtml" endnotes
--       , mitem "application/xhtml+xml" "chart" "balloon_data.xhtml" chart
--       , mitem "aud1" "audio/mp4" "audio/Hot_Air_Audio.m4a" empty
--       , mitem "vid1" "video/mp4" "video/inflating-balloon.mp4" empty
--       , mitem "pdf" "application/pdf" "pdf/luftschiffahrt.pdf" empty
--       , mitemp "cover-image" "img1" "images/jpeg" "images/cover.jpg" empty
--       , mitem "img2" "images/jpeg" "images/hot_air_balloon.jpg" empty
--       , mitem "img3" "images/png" "images/balloon_data.png" empty
--       , mitem "img4" "images/jpeg" "images/inflating-poster-image.jpg" empty
--       , mitem "img5" "images/jpeg" "images/luftschiffahrt-poster.jpg" empty
--       , mitem "cover-image" "images/png" "images/cover-image.png" empty
--       ]
--     sp :: (Epub repr, Base repr) => repr
--     sp = spine $ foldr1 (#) [itemref "cover" True
--       , itemref "chapter1" True
--       , itemref "chapter2" True
--       , itemref "end" False
--       , itemref "bib" True
--       , itemref "chart" False]

-- flowing, bd :: (Styles repr, Base repr) => repr
-- flowing = foldr1 (#) [
--     style "@font-face" [attr "font-family" "DrukWide"
--       , attr "font-style" "normal"
--       , attr "font-weight" "normal"
--       , attr "src" "url(../fonts/DrukWide-Medium.ttf)"
--       ]
--     , style "body" [attr "font-family" "ui-serif, serif"]
--     , style "h1, h2, h3" [attr "font-weight" "normal"]
--     , style "h1" [
--         attr "color" "#000000"
--       , attr "text-align" "left"
--       , attr "font-size" "300.0%"
--       , attr "font-weight" "600"
--       , attr "margin-top" "8.0%"
--       , attr "margin-bottom" "8.0%"
--       , attr "hyphens" "none"
--       ]
--     , style "p" [
--       attr "text-align" "left"
--       , attr "font-size" "1em"
--       , attr "line-height" "1.3em"
--       ]
--     , style ".heading-with-text" [attr "break-inside" "avoid"]
--     , style "a" [
--       attr "color" "#154DF9"
--       , attr "text-decoration" "none"
--       ]
--   ]
-- bd = flowing

-- tocf, coverf, chapter1, chapter2, endnotes, chart :: (Xhtml repr, Base repr) => repr
-- tocf = empty
-- coverf = xml # (html [
--   tag "head" [tag "title" [s "Flowing Example"]
--     , tag' "meta" [("charset", "utf-8")], tag' "link" [("rel", "stylesheet"), ("type", "text/css"), ("href", "css/flowing.css")]]
--   , tagci "coverpage" "coverpage" "body" [div "titleContainer" [tagi "title1a" "h1" [s "In the"], tagi "title1b" "h1" [s "Flow"], tagi "title2" "h2" [s "A design guide to flowing style EPUBs"], tagi "title3" "h2" [s "Version 3.3"]]] 
--   ])
-- chapter1 = xml # (html [
--   tag "head" [tag "title" [s "A Guide to the EPUB Flowing Text Format"]
--     , tag' "meta" [("charset", "utf-8")], tag' "link" [("rel", "stylesheet"), ("type", "text/css"), ("href", "css/flowing.css")]]
--   , tag "body" [div "chapter" [
--     tag "h1" [element "span" [("id", "p01"), ("epub:type", "pagebreak")] [], s "A Guide to the EPUB Flowing Text Format"]
--     , p "This short guide was designed to serve as an example of a “flowing” style of book. It is, in essence, a book about how to make a book. A “flowing” book employs text that flows from page to page. This approach allows readers to change the text size to suit their needs. This manual contains examples of content and formatting supported by the flowing book format and guidance on how to implement these features. By unzipping this EPUB, you can look at the files that were used to build this book, and get an understanding of how it was created."
--     , pci "quote" "font-color" "Your book can become more visually interesting simply by defining the style, color, size, and font of a single line of text."
--     , tagi' "font-style" "h3" "Font Styles"
--     , tag "ul" [li "Normal", lic "italic" "Italic"]
--   ]]])
-- chapter2 = empty
-- endnotes = empty
-- chart = empty

containerXml :: Xml repr => repr Element
containerXml = doc $ element "container" .@ (attribute "version" .= value "1.0" # attribute "xmlns" .= value "urn:oasis:names:tc:opendocument:xmlns:container") .> element "rootfiles" .> element "rootfile" .@ (attribute "full-path" .= value "OEBPS/content.opf" # attribute "media-type" .= value "application/oebps-package+xml")

opf :: Xml repr => repr Element
-- opf = (element "package" .@ (attribute "id" .= value "1" # attribute "class" .= value "hello")) # (element "package" .@ (attribute "id" .= value "2")) # (element "package" .@ (attribute "id" .= value "3" # attribute "class" .= value "world")) # (element "package" .@ (attribute "id" .= value "4"))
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
        # xhtml "toc" "toc.xhtml" (attribute "properties" .= value "nav")
        # xhtml "cover" "cover.xhtml" empty
        )
      sp = element "spine"
      css i h = element "item" .@ (attribute "id" .= value i # attribute "href" .= value h # attribute "media-type" .= value "text/css")
      xhtml i h nvs = element "item" .@ (attribute "id" .= value i # attribute "href" .= value h # attribute "media-type" .= value "xhtml+xml" # nvs)
