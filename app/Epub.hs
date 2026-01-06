{-# LANGUAGE FlexibleInstances #-}
module Epub where
import Base (Base(..))
import Doc (Doc(..))

class Epub repr where
  epub :: String -> repr -> repr
  mimetype :: repr
  containerxml :: repr
  -- TODO: deal with nav epub-type
  toc :: repr -> repr
  opf :: repr -> repr -> repr -> repr
  metadata :: repr -> repr
  title :: String -> repr
  language :: String -> repr
  identifier :: String -> repr
  modified :: String -> repr
  manifest :: repr -> repr
  mitem :: String -> String -> repr -> repr
  spine :: repr -> repr
  idref :: String -> repr
  xhtml :: String {- name -} -> String {- title -} -> repr -> repr
  stylesheet :: repr -> repr

-- Those are the visible interfaces
book :: (Epub repr, Doc repr, Base repr) => repr
book = epub "InSearchOfTheObvious" $
  (opf (metadata (Epub.title "In Search of the Obvious" # language "en" # identifier "urn:uuid:12345678-1234-1234-1234-123456789012" # modified "2024-06-01T12:00:00Z"))
    (manifest $ (mitem "id:ch1" "application/xhtml+xml" $ xhtml "Chapter1.xhtml" "Chapter 1" empty) # 
      (mitem "id:css" "text/css" $ stylesheet empty)) 
    (spine $ idref "chapter1"))
  # (toc $ nav $ enumerate $ item (link "Chapter1.xhtml" "Chapter 1"))
  # mimetype
  # containerxml

-- instance Epub [String] where
--   epub dir = (++ [ "Created EPUB at directory: " ++ dir ])
--   mimetype = ["mimetype"]
--   metadata content = [ "Metadata: " ++ intercalate ", " content ]
--   title t = [ "Title: " ++ t ]
--   language l = [ "Language: " ++ l ]
--   identifier id1 = [ "Identifier: " ++ id1 ]
--   modified m = [ "Modified: " ++ m ]
--   manifest items = [ "Manifest: " ++ intercalate ", " (concat items) ]
--   mitem i content = [ "Item: " ++ i ++ " Href: " ++ concat content ]
--   spine items = [ "Spine: " ++ intercalate ", " (concat items) ]
--   idref i = [ "IDRef: " ++ i ]
--   toc navStr = [ "TOC: " ++ intercalate ", " (concat navStr) ]
--   xhtml filename titleStr body = [ filename, c ]
--     where
--       c = "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<html xmlns=\"http://www.w3.org/1999/xhtml\" xmlns:epub=\"http://www.idpf.org/2007/ops\">\n<head><meta charset=\"UTF-8\" />\n<title>" ++ titleStr ++ "</title>\n<link rel=\"stylesheet\" type=\"text/css\" href=\"stylesheet.css\" />\n</head>\n<body>\n" ++ concat body ++ "\n</body>\n</html>"
--   stylesheet content = [ "stylesheet.css", concat content ]
--   containerxml = ["META-INF/container.xml"]
--   opf _ _ = (++ ["OEBPS/content.opf"])

view :: [String] -> [String]
view = id

-- newtype DryRun = DryRun { dryRun :: [(String {- name -}, String {- content -})] }

-- instance Base DryRun where
--   (DryRun a) # (DryRun b) = DryRun (a ++ b)

-- instance Doc DryRun where
--   empty = DryRun []
--   nav _ = DryRun []
--   enumerate _ = DryRun []
--   item _ = DryRun []
--   link _ _ = DryRun []
--   title _ = DryRun []
--   subtitle _ = DryRun []
--   heading _ = DryRun []
--   paragraph _ = DryRun []
--   dropcap _ = DryRun []
--   text _ = DryRun []
--   pre _ = DryRun []
--   emphasis _ = DryRun []
--   strong _ = DryRun []
--   box _ = DryRun []

-- instance Epub DryRun where
--   epub dir (DryRun content) = DryRun (content ++ [ (dir ++ ".epub", "Created EPUB at directory: " ++ dir) ])
--   mimetype = DryRun [("mimetype", "application/epub+zip")]
--   containerxml = DryRun [("(META-INF/container.xml", "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<container version=\"1.0\" xmlns=\"urn:oasis:names:tc:opendocument:xmlns:container\">\n  <rootfiles>\n    <rootfile full-path=\"OEBPS/content.opf\" media-type=\"application/oebps-package+xml\"/>\n  </rootfiles>\n</container>\"")]
--   opf x y z = DryRun [("OEBPS/content.opf", c)]
--     where
--       metadata' = concatMap snd $ dryRun x
--       manifest' = concatMap snd $ dryRun y
--       spine' = concatMap snd $ dryRun z
--       c = "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n" ++
--              "<package xmlns=\"http://www.idpf.org/2007/opf\" version=\"3.0\" unique-identifier=\"bookid\">\n" ++
--              metadata' ++
--              manifest' ++
--              spine' ++
--              "</package>\n"

--   metadata (DryRun xs) = DryRun [("", content)]
--     where
--       content = "<metadata xmlns:opf=\"http://www.idpf.org/2007/opf\" xmlns:dc=\"http://purl.org/dc/elements/1.1/\">\n" ++ concatMap snd xs ++ "</metadata>\n"
--   title s = DryRun [("", "  <dc:title>" ++ s ++ "</dc:title>\n")]
--   language l = DryRun [("", "  <dc:language>" ++ l ++ "</dc:language>\n")]
--   identifier i = DryRun [("", "  <dc:identifier id=\"bookid\">" ++ i ++ "</dc:identifier>\n")]
--   modified m = DryRun [("", "  <meta property=\"dcterms:modified\">" ++ m ++ "</meta>\n")]
--   manifest xs = DryRun [("", "<manifest>\n" ++ xs' ++ "</manifest>\n")]
--     where
--       xs' = concatMap snd $ concatMap dryRun xs
--   mitem _ xs = xs
--   spine _ = DryRun []
--   idref _ = DryRun []
--   toc _ = DryRun ["tocx.xhtml"]
--   xhtml x _ _ = DryRun ["XHTML File: " ++ x]
--   stylesheet _ = DryRun ["Stylesheet"]
