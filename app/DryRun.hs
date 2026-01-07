{-# LANGUAGE LambdaCase #-}
module DryRun where
import Base (Base (..))
import Epub (Epub (..))
import Doc (Doc (..))
import Styles (Styles (..), Attributes (..))

data DryRun = DryRun { result :: [(String {- name -}, String {- content -})], acc :: String } deriving Show

updateAcc :: (DryRun -> String) -> DryRun -> DryRun
updateAcc f dr = DryRun { result = result dr, acc = f dr }

fromAcc :: String -> DryRun
fromAcc = DryRun []

dryRun :: DryRun -> DryRun
dryRun = id

instance Base DryRun where
  (DryRun a1 a2) # (DryRun b1 b2) = DryRun (a1 ++ b1) (a2 ++ b2)

instance Epub DryRun where
  epub d dr = DryRun (result dr ++ [(d ++ ".epub", "")]) ""
  mimetype = DryRun [("mimetype", "application/epub+zip")] ""
  containerxml = DryRun [("META-INF/container.xml", "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<container version=\"1.0\" xmlns=\"urn:oasis:names:tc:opendocument:xmlns:container\">\n  <rootfiles>\n    <rootfile full-path=\"OEBPS/content.opf\" media-type=\"application/oebps-package+xml\"/>\n  </rootfiles>\n</container>\"")] ""
  toc dr = DryRun (result dr ++ [("toc.xhtml", acc dr)]) ""
  nav = updateAcc (\x -> "<nav  epub:type=\"toc\">" ++ acc x ++ "</nav>")
  opf md mf sp = DryRun (result md ++ result mf ++ result sp ++ [("OEBPS/content.opf", c)]) ""
    where
      c = "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n" ++
             "<package xmlns=\"http://www.idpf.org/2007/opf\" version=\"3.0\" unique-identifier=\"bookid\">\n" ++
             acc md ++
             acc mf ++
             acc sp ++
             "</package>\n"
  metadata = updateAcc $ \x -> "<metadata xmlns:opf=\"http://www.idpf.org/2007/opf\" xmlns:dc=\"http://purl.org/dc/elements/1.1/\">\n" ++ acc x ++ "</metadata>\n" 
  title s = fromAcc $ "  <dc:title>" ++ s ++ "</dc:title>\n"
  language l = fromAcc $ "  <dc:language>" ++ l ++ "</dc:language>\n"
  identifier i = fromAcc $ "  <dc:identifier id=\"bookid\">" ++ i ++ "</dc:identifier>\n"
  modified m = fromAcc $ "  <meta property=\"dcterms:modified\">" ++ m ++ "</meta>\n"
  manifest = updateAcc (\x -> "<manifest>\n" ++ acc x ++ "</manifest>\n")
  mitem i t = updateAcc (\x -> "<item id=\"" ++ i ++ "\" media-type=\"" ++ t ++ "\" href=\"" ++ acc x ++ "\"/>") -- filename is passed in through `acc`
  spine = updateAcc (\x -> "<spin>" ++ acc x ++ "</spine>")
  idref s = fromAcc $ "<itemref idref=\"" ++ s ++ "/>"
  xhtml n t dr = DryRun (result dr ++ [(n, "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<html xmlns=\"http://www.w3.org/1999/xhtml\" xmlns:epub=\"http://www.idpf.org/2007/ops\">\n<head><meta charset=\"UTF-8\" />\n<title>" ++ t ++ "</title>\n<link rel=\"stylesheet\" type=\"text/css\" href=\"stylesheet.css\" />\n</head>\n<body>\n" ++ acc dr ++ "\n</body>\n</html>")]) n -- pass filename
  stylesheet c = DryRun (result c ++ [("stylesheet.css", acc c)]) "stylesheet.css" -- pass filename

instance Doc DryRun where
  empty = fromAcc ""
  enumerate = updateAcc (\x -> "<ol>" ++ acc x ++ "</ol>")
  item = updateAcc (\x -> "<li>" ++ acc x ++ "</li>")
  link h c = fromAcc $ "<link rel=\"stylesheet\" type=\"text/css\" href=\"" ++ h ++ "\">" ++ c ++ "</link>"
  title t = fromAcc $ "<h1>" ++ t ++ "</h1>"
  subtitle t = fromAcc $ "<div class=\"subtitle\">" ++ t ++ "</div>"
  heading t = fromAcc $ "<h2>" ++ t ++ "</h2>"
  paragraph = updateAcc (\x -> "<p>" ++ acc x ++ "</p>")
  dropcap = updateAcc (\x -> "<div class=\"dropcap\">" ++ acc x ++ "</div>")
  text = fromAcc
  pre t = fromAcc $ "<pre>" ++ t ++ "</pre>"
  emphasis = updateAcc $ \x -> "<em>" ++ acc x ++ "</em>"
  strong = updateAcc $ \x -> "<strong>" ++ acc x ++ "</strong>"
  box = updateAcc $ \x -> "<div class=\"box\">" ++ acc x ++ "</div>"

instance Styles DryRun where
  bodyStyle = updateAcc $ \x -> "body {" ++ acc x ++ "}"
  titleStyle = updateAcc $ \x -> "h1 {" ++ acc x ++ "}"
  subtitleStyle = updateAcc $ \x -> ".subtitle {" ++ acc x ++ "}"
  headingStyle = updateAcc $ \x -> "h2 {" ++ acc x ++ "}"
  paragraphStyle = updateAcc $ \x -> "p {" ++ acc x ++ "}"
  paragraphIndent = updateAcc $ \x -> "p + p {" ++ acc x ++ "}"
  dropcapStyle = updateAcc $ \x -> ".dropcap {" ++ acc x ++ "}"
  preStyle = updateAcc $ \x -> "pre {" ++ acc x ++ "}"
  emphasisStyle = updateAcc $ \x -> "em {" ++ acc x ++ "}"
  strongStyle = updateAcc $ \x -> "strong {" ++ acc x ++ "}"
  boxStyle = updateAcc $ \x -> ".box {" ++ acc x ++ "}"
  itemizeStyle = updateAcc $ \x -> "ul {" ++ acc x ++ "}"
  enumerateStyle = updateAcc $ \x -> "ol {" ++ acc x ++ "}"
  itemStyle = updateAcc $ \x -> "li {" ++ acc x ++ "}"

instance Attributes DryRun where
  fontFamily s = fromAcc $ "font-family: " ++ s ++ "; "
  fontSize s = fromAcc $ "font-size: " ++ s ++ "; "
  fontStyle s = fromAcc $ "font-style: " ++ s ++ "; "
  fontWeight s = fromAcc $ "font-weight: " ++ s ++ "; "
  color s = fromAcc $ "color: " ++ s ++ "; "
  backgroundColor s = fromAcc $ "background-color: " ++ s ++ "; "
  margin t r b l = fromAcc $ "margin: " ++ t ++ " " ++ r  ++ " " ++ b  ++ " " ++ l ++ "; "
  padding t r b l = fromAcc $ "padding: " ++ t ++ " " ++ r  ++ " " ++ b  ++ " " ++ l ++ "; "
  indent s = fromAcc $ "text-indent: " ++ s ++ "px; "
  border s = fromAcc $ "border: " ++ s ++ "; "
  floatLeft = fromAcc "float: left;"
