{-# LANGUAGE FlexibleInstances #-}
module Doc where
import Base ( Base(..), tag, div )
import Prelude hiding (div)

class Doc repr where
  empty :: repr
  enumerate :: repr -> repr
  item :: repr -> repr
  link :: String {- href -} -> String {- label -} -> repr
  title :: String -> repr
  subtitle :: String -> repr
  heading :: String -> repr
  subheading :: String -> repr
  paragraph :: repr -> repr
  dropcap :: repr -> repr
  text :: String -> repr
  pre :: String -> repr
  emphasis :: repr -> repr
  strong :: repr -> repr
  box :: repr -> repr
  xhtml :: String -> repr -> repr
  nav :: repr -> repr
  nav' :: repr -> repr

section' :: (Doc repr, Base repr) => [repr] -> repr
section' = foldr1 (#)

p :: Doc repr => String -> repr
p = paragraph . text

p2 :: Doc repr => repr -> repr
p2 = paragraph

italic :: Doc repr => String -> repr
italic = emphasis . text

em :: Doc repr => String -> repr
em = italic

bold :: Doc repr => String -> repr
bold = strong . text

b :: Doc repr => String -> repr
b = bold

instance Doc String where
  empty = ""
  enumerate = tag "ol"
  item = tag "li"
  link h c = "<a href=\"" ++ h ++ "\">" ++ c ++ "</a>\n"
  title = tag "h1"
  subtitle = div "subtitle"
  heading = tag "h2"
  subheading = tag "h3"
  paragraph = tag "p"
  dropcap = div "dropcap"
  text = id
  pre = tag "pre"
  emphasis = tag "em"
  strong = tag "strong"
  box = div "box"
  xhtml t c = "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<html xmlns=\"http://www.w3.org/1999/xhtml\" xmlns:epub=\"http://www.idpf.org/2007/ops\">\n<head>\n  <meta charset=\"UTF-8\" />\n  <title>" ++ t ++ "</title>\n  <link rel=\"stylesheet\" type=\"text/css\" href=\"stylesheet.css\" />\n</head>\n<body>\n" ++ c ++ "</body>\n</html>\n"
  nav = tag "nav"
  nav' s = "<nav epub:type=\"toc\">" ++ s ++ "</nav>"

view :: String -> String
view = id
