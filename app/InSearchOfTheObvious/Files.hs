module InSearchOfTheObvious.Files where
import File ( File(..), run, Xhtml )
import Chapter ( List (..), Chapter (..) )
import Styles ( Styles, Attributes )
import InSearchOfTheObvious.Chapter1 (doc)
import InSearchOfTheObvious.Styles (styles)
import Mimetype (mimetype)
import ContainerXml (containerXml)
import Data.Foldable (traverse_)
import ContentOpf (contentOpf, Manifest (..), Spine (..), ContentOpf, Metadata (..))
import Prelude hiding (id)
import Toc (tocXhtml, Toc)
import Base (Base(..))

chapter1 :: (File repr, Xhtml repr, Chapter repr, List repr) => repr
chapter1 = file "OEBPS/Chapter1.xhtml" doc

stylesheet :: (File repr, Styles repr, Attributes repr) => repr
stylesheet = file "OEBPS/stylesheet.css" styles

opf :: (File repr, ContentOpf repr, Metadata repr, Manifest repr, Spine repr, Base repr) => repr
opf = file "OEBPS/content.opf" (contentOpf metadata' manifest' spine')
  where
    metadata' = metadata $
                  ContentOpf.title "In Search of the Obvious" Base.#
                  language "en" Base.#
                  identifier "bookid" "urn:uuid:12345" Base.#
                  modified "2024-06-01T12:00:00Z"
    manifest' = manifest
                  [ ContentOpf.item (id "chapter1") (href "Chapter1.xhtml") (mediaType "application/xhtml+xml")
                  , ContentOpf.item (id "stylesheet") (href "stylesheet.css") (mediaType "text/css")
                  ]
    spine' = spine
                  [ itemref "chapter1"
                  ]

toc :: (File repr, Toc repr, Xhtml repr, Chapter repr, List repr) => repr
toc = file "OEBPS/toc.xhtml" $ tocXhtml nav
  where
    nav = enumerate [ Chapter.item $ link "Chapter1.xhtml" "Chapter 1" ]

generateFiles :: IO ()
generateFiles = traverse_ (\n -> (run (directory "InSearchOfTheObvious" n) >>= putStrLn)) [chapter1, stylesheet, mimetype, containerXml, opf, toc]
