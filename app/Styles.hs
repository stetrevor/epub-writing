{-# LANGUAGE TypeSynonymInstances #-}
{-# LANGUAGE FlexibleInstances #-}
module Styles where

class Styles repr where
  bodyStyle :: repr -> repr
  titleStyle :: repr -> repr
  subtitleStyle :: repr -> repr
  headingStyle :: repr -> repr
  paragraphStyle :: repr -> repr
  paragraphIndent :: repr -> repr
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
  margin :: String -> String -> String -> String -> repr
  padding :: String -> String -> String -> String -> repr
  indent :: String -> repr
  border :: String -> repr

instance Styles String where
  bodyStyle s = "body {" ++ s ++ "}"
  titleStyle s = "h1 {" ++ s ++ "}"
  subtitleStyle s = ".subtitle {" ++ s ++ "}"
  headingStyle s = "h2 {" ++ s ++ "}"
  paragraphStyle s = "p {" ++ s ++ "}"
  paragraphIndent s = "p + p {" ++ s ++"}"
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
  a # b = a ++ b

instance Attributes String where
  fontFamily s = "font-family: " ++ s ++ "; "
  fontSize s = "font-size: " ++ s ++ "; "
  fontStyle s = "font-style: " ++ s ++ "; "
  fontWeight s = "font-weight: " ++ s ++ "; "
  color c = "color: " ++ c ++ "; "
  backgroundColor c = "background-color: " ++ c ++ "; "
  margin t r b l = "margin: " ++ t ++ " " ++ r  ++ " " ++ b  ++ " " ++ l ++ "; "
  padding t r b l = "padding: " ++ t ++ " " ++ r  ++ " " ++ b  ++ " " ++ l ++ "; "
  indent i = "text-indent: " ++ i ++ "px; "
  border s = "border: " ++ s ++ "; "

styleSheet :: String -> String
styleSheet = id

f :: String -> String -> IO String -> IO String
f b a s = do
  s' <- s
  return $ b ++ s' ++ a

instance Styles (IO String) where
  bodyStyle = f "body {" "}"
  titleStyle = f "h1 {" "}"
  subtitleStyle = f ".subtitle {" "}"
  headingStyle = f "h2 {" "}"
  paragraphStyle = f "p {" "}"
  paragraphIndent = f "p + p {" "}"
  dropcapStyle = f ".dropcap {" "}"
  preStyle = f "pre {" "}"
  emphasisStyle = f "em {" "}"
  strongStyle = f "strong {" "}"
  boxStyle = f ".box {" "}"
  itemizeStyle = f "ul {" "}"
  enumerateStyle = f "ol {" "}"
  itemStyle = f "li {" "}"
  tableStyle = f "table {" "}"
  rowStyle = f "tr {" "}"
  cellStyle = f "td {" "}"
  a # b = liftA2 (++) a b

instance Attributes (IO String) where
  fontFamily s = return $ "font-family: " ++ s ++ "; "
  fontSize s = return $ "font-size: " ++ s ++ "; "
  fontStyle s = return $ "font-style: " ++ s ++ "; "
  fontWeight s = return $ "font-weight: " ++ s ++ "; "
  color c = return $ "color: " ++ c ++ "; "
  backgroundColor c = return $ "background-color: " ++ c ++ "; "
  margin t r b l = return $ "margin: " ++ t ++ " " ++ r  ++ " " ++ b  ++ " " ++ l ++ "; "
  padding t r b l = return $ "padding: " ++ t ++ " " ++ r  ++ " " ++ b  ++ " " ++ l ++ "; "
  indent i = return $ "text-indent: " ++ i ++ "; "
  border s = return $ "border: " ++ s ++ "; "

styleList :: (Styles repr, Attributes repr) => [repr] -> repr
styleList = foldr1 (#)
