module DryRun where
import Base (Base (..))
import Epub (Epub (..))
import Doc (Doc (..))
import Styles (Styles (..), Attributes (..))

newtype DryRun = DryRun { dryRun :: [FC] } deriving Show

data FC = FC { fcF :: String, fcC :: String } deriving Show

fc :: String -> String -> [FC]
fc x y = [FC x y]

fcFs :: DryRun -> String
fcFs = concatMap fcF . dryRun

fcCs :: DryRun -> String
fcCs = concatMap fcC . dryRun

instance Base DryRun where
  (DryRun a) # (DryRun b) = DryRun (a ++ b)

instance Epub DryRun where
  epub d fcs = DryRun $ dryRun fcs ++ fc (d ++ ".epub") ""
  mimetype = DryRun $ fc "mimetype" "application/epub+zip"
  containerxml = DryRun $ fc "META-INF/container.xml" "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<container version=\"1.0\" xmlns=\"urn:oasis:names:tc:opendocument:xmlns:container\">\n  <rootfiles>\n    <rootfile full-path=\"OEBPS/content.opf\" media-type=\"application/oebps-package+xml\"/>\n  </rootfiles>\n</container>\""
  toc drs = DryRun $ fc "toc.xhtml" (fcCs drs)
  opf md mf sp = DryRun $ fc "OEBPS/content.opf" c
    where
      c = "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n" ++
             "<package xmlns=\"http://www.idpf.org/2007/opf\" version=\"3.0\" unique-identifier=\"bookid\">\n" ++
             fcCs md ++
             fcCs mf ++
             fcCs sp ++
             "</package>\n"
  metadata m = DryRun $ fc "" c
    where
      c = "<metadata xmlns:opf=\"http://www.idpf.org/2007/opf\" xmlns:dc=\"http://purl.org/dc/elements/1.1/\">\n" ++ fcCs m ++ "</metadata>\n" 
  title s = DryRun $ fc "" $ "  <dc:title>" ++ s ++ "</dc:title>\n"
  language l = DryRun $ fc "" $ "  <dc:language>" ++ l ++ "</dc:language>\n"
  identifier i = DryRun $ fc "" $ "  <dc:identifier id=\"bookid\">" ++ i ++ "</dc:identifier>\n"
  modified m = DryRun $ fc "" $ "  <meta property=\"dcterms:modified\">" ++ m ++ "</meta>\n"
  -- TODO: populate files in manifest
  manifest m = DryRun $ fc "" $ "<manifest>\n" ++ fcCs m ++ "</manifest>\n"
  -- TODO: Add property support for toc.xhtml
  mitem i t f = DryRun $ fc "" $ "<item id=\"" ++ i ++ "\" media-type=\"" ++ t ++ "\" href=\"" ++ fcFs f ++ "\"/>"
  spine xs = DryRun $ fc "" $ "<spin>" ++ fcCs xs ++ "</spine>"
  idref s = DryRun $ fc "" $ "<itemref idref=\"" ++ s ++ "/>"
  xhtml n t c = DryRun $ fc n $ "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<html xmlns=\"http://www.w3.org/1999/xhtml\" xmlns:epub=\"http://www.idpf.org/2007/ops\">\n<head><meta charset=\"UTF-8\" />\n<title>" ++ t ++ "</title>\n<link rel=\"stylesheet\" type=\"text/css\" href=\"stylesheet.css\" />\n</head>\n<body>\n" ++ fcCs c ++ "\n</body>\n</html>"
  stylesheet c = DryRun $ fc "stylesheet.css" $ fcCs c

dr :: String -> DryRun
dr = DryRun . fc ""

instance Doc DryRun where
  empty = dr ""
  nav = dr . fcCs
  enumerate c = dr $ "<ol>" ++ fcCs c ++ "</ol>"
  item = dr . fcCs
  link h c = dr $ "<link rel=\"stylesheet\" type=\"text/css\" href=\"" ++ h ++ "\">" ++ c ++ "</link>"
  title t = dr $ "<h1>" ++ t ++ "</h1>"
  subtitle t = dr $ "<div class=\"subtitle\">" ++ t ++ "</div>"
  heading t = dr $ "<h2>" ++ t ++ "</h2>"
  paragraph t = dr $ "<p>" ++ fcCs t ++ "</p>"
  dropcap t = dr $ "<div class=\"dropcap\">" ++ fcCs t ++ "</div>"
  text t = dr t
  pre t = dr $ "<pre>" ++ t ++ "</pre>"
  emphasis t = dr $ "<em>" ++ fcCs t ++ "</em>"
  strong t = dr $ "<strong>" ++ fcCs t ++ "</strong>"
  box t = dr $ "<div class=\"box\">" ++ fcCs t ++ "</div>"

instance Styles DryRun where
  bodyStyle s = dr $ "body {" ++ fcCs s ++ "}"
  titleStyle s = dr $ "h1 {" ++ fcCs s ++ "}"
  subtitleStyle s = dr $ ".subtitle {" ++ fcCs s ++ "}"
  headingStyle s = dr $ "h2 {" ++ fcCs s ++ "}"
  paragraphStyle s = dr $ "p {" ++ fcCs s ++ "}"
  paragraphIndent s = dr $ "p + p {" ++ fcCs s ++ "}"
  dropcapStyle s = dr $ ".dropcap {" ++ fcCs s ++ "}"
  preStyle s = dr $ "pre {" ++ fcCs s ++ "}"
  emphasisStyle s = dr $ "em {" ++ fcCs s ++ "}"
  strongStyle s = dr $ "strong {" ++ fcCs s ++ "}"
  boxStyle s = dr $ ".box {" ++ fcCs s ++ "}"
  itemizeStyle s = dr $ "ul {" ++ fcCs s ++ "}"
  enumerateStyle s = dr $ "ol {" ++ fcCs s ++ "}"
  itemStyle s = dr $ "li {" ++ fcCs s ++ "}"

instance Attributes DryRun where
  fontFamily s = dr $ "font-family: " ++ s ++ "; "
  fontSize s = dr $ "font-size: " ++ s ++ "; "
  fontStyle s = dr $ "font-style: " ++ s ++ "; "
  fontWeight s = dr $ "font-weight: " ++ s ++ "; "
  color s = dr $ "color: " ++ s ++ "; "
  backgroundColor s = dr $ "background-color: " ++ s ++ "; "
  margin t r b l = dr $ "margin: " ++ t ++ " " ++ r  ++ " " ++ b  ++ " " ++ l ++ "; "
  padding t r b l = dr $ "padding: " ++ t ++ " " ++ r  ++ " " ++ b  ++ " " ++ l ++ "; "
  indent s = dr $ "text-indent: " ++ s ++ "px; "
  border s = dr $ "border: " ++ s ++ "; "
  floatLeft = dr "float: left;"
