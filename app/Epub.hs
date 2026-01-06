{-# LANGUAGE FlexibleInstances #-}
module Epub where
import Base (Base(..))
import Data.List (intercalate)
import Doc (Doc(..))

class Epub repr where
  epub :: String -> repr -> repr
  mimetype :: repr
  containerxml :: repr
  toc :: [repr] -> repr
  opf :: repr -> repr
  metadata :: repr -> repr
  title :: String -> repr
  language :: String -> repr
  identifier :: String -> repr
  modified :: String -> repr
  manifest :: [repr] -> repr
  mitem :: String -> repr -> repr
  spine :: [repr] -> repr
  idref :: String -> repr
  xhtml :: String -> repr -> repr -> repr
  stylesheet :: repr -> repr

-- Those are the visible interfaces
book :: (Epub repr, Doc repr, Base repr) => repr
book = epub "InSearchOfTheObvious" (opf (metadata (title "In Search of the Obvious" # language "en" # identifier "urn:uuid:12345678-1234-1234-1234-123456789012" # modified "2024-06-01T12:00:00Z") # 
             manifest [ mitem "id:ch1" $ xhtml "Chapter1.xhtml" (title "Chapter 1") empty,
              mitem "id:css" $ stylesheet empty
                      ] #
             spine [ idref "chapter1"
                   ])
           # toc [ nav $ enumerate [ item (link "Chapter1.xhtml" "Chapter 1") ]]
           # mimetype
           # containerxml
           )

instance Epub [String] where
  epub dir = (++ [ "Created EPUB at directory: " ++ dir ])
  mimetype = ["mimetype"]
  metadata content = [ "Metadata: " ++ intercalate ", " content ]
  title t = [ "Title: " ++ t ]
  language l = [ "Language: " ++ l ]
  identifier id1 = [ "Identifier: " ++ id1 ]
  modified m = [ "Modified: " ++ m ]
  manifest items = [ "Manifest: " ++ intercalate ", " (concat items) ]
  mitem i content = [ "Item: " ++ i ++ " Href: " ++ concat content ]
  spine items = [ "Spine: " ++ intercalate ", " (concat items) ]
  idref i = [ "IDRef: " ++ i ]
  toc navStr = [ "TOC: " ++ intercalate ", " (concat navStr) ]
  xhtml filename titleStr body = [ "XHTML File: " ++ filename ++ " " ++ concat titleStr ++ " Body: " ++ concat body ]
  stylesheet content = [ "Stylesheet Content: " ++ concat content ]
  containerxml = ["META-INF/container.xml"]
  opf = (++ ["OEBPS/content.opf"])

view :: [String] -> [String]
view = id

newtype DryRun = DryRun { dryRun :: [String] }

instance Base DryRun where
  (DryRun a) # (DryRun b) = DryRun (a ++ b)

instance Doc DryRun where
  empty = DryRun []
  nav _ = DryRun []
  enumerate _ = DryRun []
  item _ = DryRun []
  link _ _ = DryRun []

instance Epub DryRun where
  epub dir (DryRun content) = DryRun (content ++ [ "Created EPUB at directory: " ++ dir ])
  mimetype = DryRun ["mimetype"]
  containerxml = DryRun ["META-INF/container.xml"]
  opf (DryRun content) = DryRun (content ++ ["OEBPS/content.opf"])
  metadata _ = DryRun []
  title _ = DryRun []
  language _ = DryRun []
  identifier _ = DryRun []
  modified _ = DryRun []
  manifest = DryRun . concatMap dryRun
  mitem _ xs = xs
  spine _ = DryRun []
  idref _ = DryRun []
  toc _ = DryRun ["tocx.xhtml"]
  xhtml x _ _ = DryRun ["XHTML File: " ++ x]
  stylesheet _ = DryRun ["Stylesheet"]
