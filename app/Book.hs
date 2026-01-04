module Book where

class Chapter repr where
  heading :: String -> repr
  subtitle :: String -> repr
  subheading :: String -> repr
  paragraph :: repr -> repr
  dropcap :: repr -> repr
  text :: String -> repr
  pre :: String -> repr
  emphasis :: String -> repr
  strong :: String -> repr
  box :: repr -> repr
  (#) :: repr -> repr -> repr

infixr 5 #

section :: Chapter repr => [repr] -> repr
section = foldr1 (#)

p :: Chapter repr => String -> repr
p = paragraph . text

p2 :: Chapter repr => repr -> repr
p2 = paragraph

class List repr where
  itemize :: [repr] -> repr
  enumerate :: [repr] -> repr
  item  :: repr -> repr

class Table repr where
  table :: [[repr]] -> repr
  row :: [repr] -> repr
  cell :: repr -> repr
