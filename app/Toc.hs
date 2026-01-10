module Toc where
import Base
import Epub
import Doc
import Data.Bifunctor (first)

data Toc = Toc { fp :: String, cont :: [String], sp :: [String {- idref -}], items :: [(String {- idref -}, String {- rendered html -})] }

instance Semigroup Toc where
  (Toc a1 a2 a3 a4) <> (Toc b1 b2 b3 b4) = Toc (a1 ++ b1) (a2 ++ b2) (a3 ++ b3) (a4 ++ b4)

emptyToc :: Toc
emptyToc = Toc "" [] [] []

instance Base Toc where
  (#) = (<>)

instance Epub Toc where
  epub d x = x { fp=d ++ "/" ++ fp x, cont=[c] }
    where
      t = concatMap snd . filter (\(a, _) -> a `elem` sp x) $ items x
      c = view $ xhtml "Table of Contents" $ Doc.title "Table of Contents" # (nav $ enumerate $ text t)
  containerxml = emptyToc
  opf x y z = x # y' # z
    where
      y' = y { items=map (first ("OEBPS/" ++)) $ items y }
  metadata = id
  title _ = emptyToc
  language _ = emptyToc
  identifier _ = emptyToc
  modified _ = emptyToc
  creator _ = emptyToc
  manifest = id
  mitem = _
  toc = _
  spine = _
  idref = _
  xhtmlf = _
  stylesheet = id
