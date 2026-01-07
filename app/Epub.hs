{-# LANGUAGE FlexibleInstances #-}
module Epub where
import Base (Base(..))
import Doc (Doc(..))
import Styles (Styles(titleStyle), Attributes (fontFamily))

class Epub repr where
  epub :: String -> repr -> repr
  mimetype :: repr
  containerxml :: repr
  nav :: repr -> repr
  opf :: repr -> repr -> repr -> repr
  metadata :: repr -> repr
  title :: String -> repr
  language :: String -> repr
  identifier :: String -> repr
  modified :: String -> repr
  manifest :: repr -> repr
  mitem :: String {- id -} -> String {- media type -} -> repr -> repr
  toc :: repr -> repr
  spine :: repr -> repr
  idref :: String -> repr
  xhtml :: String {- name -} -> String {- title -} -> repr -> repr
  stylesheet :: repr -> repr

-- Those are the visible interfaces
book :: (Epub repr, Doc repr, Base repr, Styles repr, Attributes repr) => repr
book = epub "DemoEpub3" $ 
  (opf 
    (metadata (Epub.title "A Demo of Epub3" # language "en" # identifier "urn:uuid:12345678-1234-1234-1234-123456789012" # modified "2024-06-01T12:00:00Z"))
    (manifest $ (mitem "ch1" "application/xhtml+xml" $ xhtml "Chapter1.xhtml" "Chapter 1" (Doc.title "Chapter 1")) # 
      (mitem "css" "text/css" $ stylesheet (titleStyle (fontFamily "sans-serif"))) # (toc . xhtml "toc.xhtml" "Table of Content" $ (Doc.title "Table of Content" # (nav $ enumerate $ item (link "Chapter1.xhtml" "Chapter 1")))))
    (spine $ idref "ch1"))
  # containerxml
