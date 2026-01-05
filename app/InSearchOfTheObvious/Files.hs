module InSearchOfTheObvious.Files where
import File
import Html
import Chapter ( List, Chapter )
import Styles ( Styles, Attributes )
import InSearchOfTheObvious.Chapter1 (doc)
import InSearchOfTheObvious.Styles (styles)
import Mimetype (mimetype)
import ContainerXml (containerXml)
import Data.Foldable (traverse_)
import ContentOpf (contentOpf, Manifest (..), Spine (..), ContentOpf, Metadata (..))
import Prelude hiding (id)
import Base (Base(..))

chapter1 :: (File repr, Html repr, Chapter repr, List repr) => repr
chapter1 = file "OEBPS/Chapter1.html" doc

stylesheet :: (File repr, Styles repr, Attributes repr) => repr
stylesheet = file "OEBPS/stylesheet.css" styles

opf :: (File repr, ContentOpf repr, Metadata repr, Manifest repr, Spine repr, Base repr) => repr
opf = file "OEBPS/content.opf" (contentOpf metadata' manifest' spine')
  where
    metadata' = metadata $
                  title "In Search of the Obvious" #
                  language "en" #
                  identifier "bookid" "urn:uuid:12345" #
                  modified "2024-06-01T12:00:00Z"
    manifest' = manifest
                  [ item (id "chapter1") (href "Chapter1.html") (mediaType "application/xhtml+xml")
                  , item (id "stylesheet") (href "stylesheet.css") (mediaType "text/css")
                  ]
    spine' = spine
                  [ itemref "chapter1"
                  ]

generateFiles :: IO ()
generateFiles = traverse_ (\n -> (run (directory "InSearchOfTheObvious" n) >>= putStrLn)) [chapter1, stylesheet, mimetype, containerXml, opf]
