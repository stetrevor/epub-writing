{-# LANGUAGE FlexibleInstances #-}
module Doc where
import Base (Base (..))

class Doc repr where
  empty :: repr
  nav :: repr -> repr
  enumerate :: repr -> repr
  item :: repr -> repr
  link :: String {- href -} -> String {- label -} -> repr
  title :: String -> repr
  subtitle :: String -> repr
  heading :: String -> repr
  paragraph :: repr -> repr
  dropcap :: repr -> repr
  text :: String -> repr
  pre :: String -> repr
  emphasis :: repr -> repr
  strong :: repr -> repr
  box :: repr -> repr

section' :: (Doc repr, Base repr) => [repr] -> repr
section' = foldr1 (#)

p :: Doc repr => String -> repr
p = paragraph . text

p2 :: Doc repr => repr -> repr
p2 = paragraph

italic :: Doc repr => String -> repr
italic = emphasis . text

bold :: Doc repr => String -> repr
bold = strong . text

instance Doc [String] where
  empty = []
  nav items = ["<nav>" ++ concat items ++ "</nav>"]
  enumerate item1 = ["<ol>"] ++ item1 ++ ["</ol>"]
  item xs = ["<li>" ++ concat xs ++ "</li>"]
  link href label = ["<a href=\"" ++ href ++ "\">" ++ label ++ "</a>"]
  title str = ["<h1>" ++ str ++ "</h1>"]
  subtitle str = ["<div class=\"subtitle\">" ++ str ++ "</div>"]
  heading str = ["<h2>" ++ str ++ "</h2>"]
  paragraph content = ["<p>"] ++ content ++ ["</p>"]
  dropcap content = ["<div class=\"dropcap\">"] ++ content ++ ["</div>"]
  text str = [str]
  pre str = ["<pre>" ++ str ++ "</pre>"]
  emphasis content = ["<em>"] ++ content ++ ["</em>"]
  strong content = ["<strong>"] ++ content ++ ["</strong>"]
  box content = ["<div class=\"box\">"] ++ content ++ ["</div>"]
