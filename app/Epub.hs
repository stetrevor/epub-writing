{-# LANGUAGE FlexibleInstances #-}
module Epub where
import Base (Base(..))
import Doc (Doc(..))
import Styles (Styles(titleStyle), Attributes (fontFamily))

class Epub repr where
  epub :: String -> repr -> repr
  mimetype :: repr
  containerxml :: repr
  toc :: repr -> repr
  nav :: repr -> repr
  opf :: repr -> repr -> repr -> repr
  metadata :: repr -> repr
  title :: String -> repr
  language :: String -> repr
  identifier :: String -> repr
  modified :: String -> repr
  manifest :: repr -> repr
  mitem :: String {- id -} -> String {- media type -} -> repr -> repr
  spine :: repr -> repr
  idref :: String -> repr
  xhtml :: String {- name -} -> String {- title -} -> repr -> repr
  stylesheet :: repr -> repr

-- Those are the visible interfaces
book :: (Epub repr, Doc repr, Base repr, Styles repr, Attributes repr) => repr
book = epub "InSearchOfTheObvious" $
  (opf (metadata (Epub.title "In Search of the Obvious" # language "en" # identifier "urn:uuid:12345678-1234-1234-1234-123456789012" # modified "2024-06-01T12:00:00Z"))
    (manifest $ (mitem "id:ch1" "application/xhtml+xml" $ xhtml "Chapter1.xhtml" "Chapter 1" (Doc.title "Chapter 1")) # 
      (mitem "id:css" "text/css" $ stylesheet (titleStyle (fontFamily "sans-serif")))) 
    (spine $ idref "chapter1"))
  # (toc $ nav $ enumerate $ item (link "Chapter1.xhtml" "Chapter 1"))
  # mimetype
  # containerxml
