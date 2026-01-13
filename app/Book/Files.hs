module Book.Files where
import File
import Book.Styles (flowingCss, balloon_dataCss)
import qualified Style
import Book.Xmls (tocXhtml, coverXhtml, chapter1Xhtml, chapter2Xhtml, endnotesXhtml, bibliographyXhtml, balloon_dataXhtml, containerXml, opf)
import qualified Xml

manifestFiles :: (File repr, Style.Style repr, Xml.Xml repr) => repr FileDescriptor
manifestFiles = file "font-DrukWide" .@ (attribute "href" .= value "fonts/DrukWide-Medium.ttf" # attribute "media-type" .= value "application/x-font-ttf" # attribute "path" {- relative to project directory -} .= value "./app/assets/fonts/DrukWide-Medium.ttf")
  # file "aud1" .@ attrs [
    ("href", "audio/Hot_Air_Audio.m4a")
  , ("media-type", "audio/mp4")
  , ("path", "./app/assets/audio/Hot_Air_Audio.m4a")
  ]
  # file "vid1" .@ attrs [
    ("href", "video/inflating-balloon.mp4")
  , ("media-type", "video/mp4")
  , ("path", "./app/assets/video/inflating-balloon.mp4")
  ]
  # file "pdf" .@ attrs [
    ("href", "pdf/luftschiffahrt.pdf")
  , ("media-type", "application/pdf")
  , ("path", "./app/assets/pdf/luftschiffahrt.pdf")
  ]
  # jpeg "img1" [("href", "images/cover.jpg"), ("path", "./app/assets/images/cover.jpg"), ("properites", "cover-image")]
  # jpeg "img2" [("href", "images/hot_air_balloon.jpg"), ("path", "./app/assets/images/hot_air_balloon.jpg")]
  # png "img3" [("href", "images/balloon_data.png"), ("path", "./app/assets/images/balloon_data.png")]
  # png "img4" [("href", "images/inflating-poster-image.png"), ("path", "./app/assets/images/inflating-poster-image.png")]
  # png "img5" [("href", "images/luftschiffahrt-poster.png"), ("path", "./app/assets/images/luftschiffahrt-poster.png")]
  # png "cover-image" [("href", "images/cover-image.png"), ("path", "./app/assets/images/cover-image.png")]
  # css "css-flo" "css/flowing.css" flowingCss
  # css "css-cht" "css/balloon_data.css" balloon_dataCss
  # xhtml "toc" [("href", "toc.xhtml"), ("properties", "nav")] tocXhtml
  # xhtml "cover" [("href", "cover.xhtml")] coverXhtml
  # xhtml "chapter1" [("href", "chapter1.xhtml"), ("properties", "svg")] chapter1Xhtml
  # xhtml "chapter2" [("href", "chapter2.xhtml")] chapter2Xhtml
  # xhtml "end" [("href", "endnotes.xhtml")] endnotesXhtml
  # xhtml "bib" [("href", "bibliography.xhtml")] bibliographyXhtml
  # xhtml "chart" [("href", "balloon_data.xhtml")] balloon_dataXhtml
  
otherFiles :: (File repr, Xml.Xml repr) => repr FileDescriptor
otherFiles = file "containerXml" .@ (attrs [("is-meta", "true"), ("href", "container.xml"), ("media-type", "application/xml")] # attribute "content" .= xmlContent containerXml)
  # file "contentOpf" .@ (attrs [ ("href", "content.opf"), ("media-type", "application/xml")] # attribute "content" .= xmlContent opf)

attrs :: File repr => [(String, String)] -> repr Attribution
attrs = foldr (#) empty . map (\(a, v) -> attribute a .= value v)

jpeg :: File repr => String -> [(String, String)] -> repr FileDescriptor
jpeg i nvs = file i .@ attrs ([(
  ("media-type", "image/jpeg")
  )] ++ nvs)

png :: File repr => String -> [(String, String)] -> repr FileDescriptor
png i nvs = file i .@ attrs ([(
  ("media-type", "image/png")
  )] ++ nvs)

css :: (File repr, Style.Style repr) => String -> String -> repr Style.Rule -> repr FileDescriptor
css i h c = file i .@ (attrs ([
  ("media-type", "text/css")
  , ("href", h)
  ]) # attribute "content" .= cssContent c)

xhtml :: (File repr, Xml.Xml repr) => String -> [(String, String)] -> repr Xml.Element -> repr FileDescriptor
xhtml i nvs c = file i .@ (attrs ([(
  ("media-type", "application/xhtml+xml")
  )] ++ nvs) # attribute "content" .= xmlContent c)
