module Book where
import Epub (Epub (..))
import Base ( Base(..) )

-- Those are the visible interfaces
book :: (Epub repr, Base repr) => repr
book = epub "assets" $ (opf md mf sp) # containerXml
  where
    md :: (Epub repr, Base repr) => repr
    md = metadata .foldr1 (#) $ [
        Epub.title "Apple Books EPUB Example v3.3"
      , language "en" , identifier "012345678" 
      , modified "2024-05-01T01:00:00Z"
      , creator "Apple Inc."
      , rights "This book is copyrighted by Apple Inc and must not be shared."]
    mf :: (Epub repr, Base repr) => repr
    mf = manifest . foldr1 (#) $ [
        mitem "text/css" "css-flo" "css/flowing.css" $ styles
      , mitem "text/css" "css-cht" "css/balloon_data.css" $ styles
      , mitemp "nav" "application/xhtml+xml" "toc" "toc.xhtml" $ tocf
      , mitem "application/x-font-ttf" "font-DrukWide" "fonts/DrukWide-Medium.ttf" empty
      , mitem "application/xhtml+xml" "cover" "cover.xhtml" coverf
      , mitemp "svg" "application/xhtml+xml" "chapter1" "chapter1.xhtml" chapter1
      , mitem "application/xhtml+xml" "chapter2" "chapter2.xhtml" chapter2
      , mitem "application/xhtml+xml" "bib" "bibliography.xhtml" endnotes
      , mitem "application/xhtml+xml" "chart" "balloon_data.xhtml" chart
      , mitem "aud1" "audio/mp4" "audio/Hot_Air_Audio.m4a" empty
      , mitem "vid1" "video/mp4" "video/inflating-balloon.mp4" empty
      , mitem "pdf" "application/pdf" "pdf/luftschiffahrt.pdf" empty
      , mitemp "cover-image" "img1" "images/jpeg" "images/cover.jpg" empty
      , mitem "img2" "images/jpeg" "images/hot_air_balloon.jpg" empty
      , mitem "img3" "images/png" "images/balloon_data.png" empty
      , mitem "img4" "images/jpeg" "images/inflating-poster-image.jpg" empty
      , mitem "img5" "images/jpeg" "images/luftschiffahrt-poster.jpg" empty
      , mitem "cover-image" "images/png" "images/cover-image.png" empty
      ]
    sp :: (Epub repr, Base repr) => repr
    sp = spine $ foldr1 (#) [itemref "cover" True
      , itemref "chapter1" True
      , itemref "chapter2" True
      , itemref "end" False
      , itemref "bib" True
      , itemref "chart" False]

styles, tocf, coverf, chapter1, chapter2, endnotes, chart :: Base repr => repr
styles = empty
tocf = empty
coverf = empty
chapter1 = empty
chapter2 = empty
endnotes = empty
chart = empty
