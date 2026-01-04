{-# LANGUAGE FlexibleInstances #-}
module File where
import Html (Html (..))
import InSearchOfTheObvious.Chapter1 (doc)
import InSearchOfTheObvious.Styles (styles)
import Chapter (Chapter, List)
import Styles (Styles, Attributes)

class File repr where
  file :: String {- name -} -> repr -> repr

chapter1 :: (File repr, Html repr, Chapter repr, List repr) => repr
chapter1 = file "InSearchOfTheObvious.html" doc

stylesheet :: (File repr, Styles repr, Attributes repr) => repr
stylesheet = file "stylesheet.css" styles

instance File (IO String) where
  file name content = do
    c <- content
    writeFile name c
    return name
