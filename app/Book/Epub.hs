{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE NamedFieldPuns #-}
module Book.Epub where
import Book.Xmls (balloon_dataXhtml, bibliographyXhtml, chapter1Xhtml, chapter2Xhtml, coverXhtml, endnotesXhtml, tocXhtml)
import Book.Journal_2026_01_07 (journal_2026_01_07)
import Xml (view)
import Epub (Asset, XhtmlFile, audioA, xhtmlA, xhtmlA', cssA, videoA, pdfA, pngA, jpgA, fontA, SpineItem, spi, spi', Metadata (..), Output(..), mitem)

output :: Output
output = Output { odir = ".output-epub", oname = "demo", oassets = "./app/assets" }

metadata :: [Metadata]
metadata = [
      Title "Apple Books EPUB Example v3.3"
    , Identifier "0123456789"
    , Lang "en"
    , Modified "2024-05-01T01:00:00Z"
    , Rights "This book is copyrighted by Apple Inc and must not be shared."
    , Creator "Apple Inc."
    , Version "3.3"
    , SpecifiedFonts True
    -- , CoverImage "cover-image"
    ]

assets :: [Asset]
assets = [
      audioA "aud1" "audio/Hot_Air_Audio.m4a"
    , fontA "font-DrukWide" "fonts/DrukWide-Medium.ttf"
    , pngA "img3" "images/balloon_data.png"
    , pngA "img-chart" "images/chart.png"
    , mitem "cover-image" "images/cover-image.png" "image/png" "cover-image"
    , jpgA "frequency" "images/frequency.jpg"
    , jpgA "img2" "images/hot_air_balloon.jpg"
    , pngA "img4" "images/inflating-poster-image.png"
    , pngA "img5" "images/luftschiffahrt-poster.png"
    , pdfA "pdf" "pdf/luftschiffahrt.pdf"
    , videoA "vid1" "video/inflating-balloon.mp4"
    , cssA "css-cht" "css/balloon_data.css"
    , cssA "css-flo" "css/flowing.css"
    ]

xhtmls :: [XhtmlFile]
xhtmls = [
    xhtmlA "chart" "balloon_data.xhtml" $ view balloon_dataXhtml
    , xhtmlA "bib" "bibliography.xhtml" $ view bibliographyXhtml
    , xhtmlA "j2026_01_07" "2026_01_07.xhtml" $ view journal_2026_01_07
    , xhtmlA' "chapter1" "chapter1.xhtml" "svg" $ view chapter1Xhtml
    , xhtmlA "chapter2" "chapter2.xhtml" $ view chapter2Xhtml
    , xhtmlA "cover" "cover.xhtml" $ view coverXhtml
    , xhtmlA "end" "endnotes.xhtml" $ view endnotesXhtml
    , xhtmlA' "toc" "toc.xhtml" "nav" $ view tocXhtml
    ]

sps :: [SpineItem]
sps = [spi "cover" 
    , spi "chapter1"
    , spi "chapter2"
    , spi "j2026_01_07"
    , spi' "end"
    , spi "bib"
    , spi' "chart"
    ]
