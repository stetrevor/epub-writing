module Toc where
import Base
import Doc
import Epub (Epub (..))
import Styles (Styles (..), Attributes (..))

newtype Toc = Toc [(Int {- level -}, String)] deriving Show

emptyToc :: a -> Toc
emptyToc = const $ Toc []

mkToc :: Int -> String -> Toc
mkToc i x = Toc [(i, x)]

instance Base Toc where
  Toc x # Toc y = Toc (x ++ y)

instance Epub Toc where
  epub _ = id
  containerxml = Toc []
  opf x y z = x # y # z
  metadata = emptyToc
  title = emptyToc
  language = emptyToc
  identifier = emptyToc
  modified = emptyToc
  creator = emptyToc
  manifest = id
  mitem _ _ = id
  spine = emptyToc
  idref = emptyToc
  xhtmlf _ = id
  stylesheet = emptyToc

instance Doc Toc where 
  empty = Toc []
  enumerate = emptyToc
  item = emptyToc
  link _ = emptyToc
  title = mkToc 1
  subtitle = emptyToc
  heading = mkToc 2
  subheading = mkToc 3
  paragraph = emptyToc
  dropcap = emptyToc
  text = emptyToc
  pre = emptyToc
  emphasis = emptyToc
  strong = emptyToc
  box = emptyToc
  xhtml _ = id
  nav = emptyToc
  nav' = emptyToc

instance Styles Toc where
  bodyStyle = emptyToc
  titleStyle = emptyToc
  subtitleStyle = emptyToc
  headingStyle = emptyToc
  paragraphStyle = emptyToc
  paragraphIndent = emptyToc
  dropcapStyle = emptyToc
  preStyle = emptyToc
  emphasisStyle = emptyToc
  strongStyle = emptyToc
  boxStyle = emptyToc
  itemizeStyle = emptyToc
  enumerateStyle = emptyToc
  itemStyle = emptyToc

instance Attributes Toc where
  fontFamily = emptyToc
  fontSize = emptyToc
  fontStyle = emptyToc
  fontWeight = emptyToc
  color = emptyToc
  backgroundColor = emptyToc
  margin _ _ _ = emptyToc 
  padding _ _ _ = emptyToc 
  indent = emptyToc
  border = emptyToc
  floatLeft = Toc []

toc :: Toc -> Toc
toc = id
