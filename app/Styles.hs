{-# LANGUAGE TypeSynonymInstances #-}
{-# LANGUAGE FlexibleInstances #-}
module Styles where

class Styles repr where
  bodyStyle :: repr -> repr
  titleStyle :: repr -> repr
  subtitleStyle :: repr -> repr
  headingStyle :: repr -> repr
  paragraphStyle :: repr -> repr
  dropcapStyle :: repr -> repr
  preStyle :: repr -> repr
  emphasisStyle :: repr -> repr
  strongStyle :: repr -> repr
  boxStyle :: repr -> repr
  itemizeStyle :: repr -> repr
  enumerateStyle :: repr -> repr
  itemStyle :: repr -> repr
  tableStyle :: repr -> repr
  rowStyle :: repr -> repr
  cellStyle :: repr -> repr
  (#) :: repr -> repr -> repr
infixr 5 #

class Attributes repr where
  fontFamily :: String -> repr
  fontSize :: String -> repr
  fontStyle :: String -> repr
  fontWeight :: String -> repr
  color :: String -> repr
  backgroundColor :: String -> repr
  margin :: Int -> Int -> Int -> Int -> repr
  indent :: Int -> repr

styles :: (Styles repr, Attributes repr) => repr
styles = bodyStyle (fontSize "12pt") # titleStyle (fontFamily "Arial" # fontSize "24pt" # fontWeight "bold")

instance Styles String where
  bodyStyle s = "body {" ++ s ++ "}"
  titleStyle s = "h1 {" ++ s ++ "}"
  subtitleStyle s = "h2 {" ++ s ++ "}"
  headingStyle s = "h3 {" ++ s ++ "}"
  paragraphStyle s = "p {" ++ s ++ "}"
  dropcapStyle s = ".dropcap {" ++ s ++ "}"
  preStyle s = "pre {" ++ s ++ "}"
  emphasisStyle s = "em {" ++ s ++ "}"
  strongStyle s = "strong {" ++ s ++ "}"
  boxStyle s = ".box {" ++ s ++ "}"
  itemizeStyle s = "ul {" ++ s ++ "}"
  enumerateStyle s = "ol {" ++ s ++ "}"
  itemStyle s = "li {" ++ s ++ "} "
  tableStyle s = "table {" ++ s ++ "}"
  rowStyle s = "tr {" ++ s ++ "} "
  cellStyle s = "td {" ++ s ++"} "
  a # b = a ++ "\n" ++ b

instance Attributes String where
  fontFamily f = "font-family: " ++ f ++ "; "
  fontSize s = "font-size: " ++ s ++ "; "
  fontStyle s = "font-style: " ++ s ++ "; "
  fontWeight s = "font-weight: " ++ s ++ "; "
  color c = "color: " ++ c ++ "; "
  backgroundColor c = "background-color: " ++ c ++ "; "
  margin t r b l = "margin: " ++ show t ++ "px " ++ show r ++ "px " ++ show b ++ "px " ++ show l ++ "px; "
  indent i = "text-indent: " ++ show i ++ "px; "

styleSheet :: String -> String
styleSheet = id
