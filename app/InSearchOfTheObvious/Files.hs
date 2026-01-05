module InSearchOfTheObvious.Files where
import File
import Html
import Chapter
import Styles
import InSearchOfTheObvious.Chapter1 (doc)
import InSearchOfTheObvious.Styles (styles)
import Mimetype (mimetype)
import ContainerXml (containerXml)
import Data.Foldable (traverse_)

chapter1 :: (File repr, Html repr, Chapter repr, List repr) => repr
chapter1 = file "Chapter1.html" doc

stylesheet :: (File repr, Styles repr, Attributes repr) => repr
stylesheet = file "stylesheet.css" styles

generateFiles :: IO ()
generateFiles = traverse_ (\n -> (run (directory "InSearchOfTheObvious" n) >>= putStrLn)) [chapter1, stylesheet, mimetype, containerXml]
