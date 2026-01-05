{-# LANGUAGE TypeSynonymInstances #-}
{-# LANGUAGE FlexibleInstances #-}
module Chapter where

class Chapter repr where
  title :: String -> repr
  subtitle :: String -> repr
  heading :: String -> repr
  paragraph :: repr -> repr
  dropcap :: repr -> repr
  text :: String -> repr
  pre :: String -> repr
  emphasis :: String -> repr
  strong :: String -> repr
  box :: repr -> repr
  link :: String -> String -> repr
  section :: repr -> repr
  (#) :: repr -> repr -> repr

infixr 5 #

section' :: Chapter repr => [repr] -> repr
section' = section . foldr1 (#)

p :: Chapter repr => String -> repr
p = paragraph . text

p2 :: Chapter repr => repr -> repr
p2 = paragraph

class List repr where
  itemize :: [repr] -> repr
  enumerate :: [repr] -> repr
  item  :: repr -> repr

class Table repr where
  table :: [repr] -> repr
  row :: [repr] -> repr
  cell :: repr -> repr

instance Chapter (IO String) where
  title str = return ("<h1>" ++ str ++ "</h1>")
  subtitle str = return ("<div class=\"subtitle\">" ++ str ++ "</div>")
  heading str = return ("<h2>" ++ str ++ "</h2>")
  paragraph content = do
    c <- content
    return ("<p>" ++ c ++ "</p>")
  dropcap content = do
    c <- content
    return ("<div class=\"dropcap\">" ++ c ++ "</div>")
  text str = return str
  pre str = return ("<pre>" ++ str ++ "</pre>")
  emphasis content = return ("<em>" ++ content ++ "</em>")
  strong content = return ("<strong>" ++ content ++ "</strong>")
  box content = do
    c <- content
    return ("<div class=\"box\">" ++ c ++ "</div>")
  link href label = return ("<a href=\"" ++ href ++ "\">" ++ label ++ "</a>")
  section content = do
    c <- content
    return ("<section>" ++ c ++ "</section>")
  a # b = liftA2 (++) a b

instance List (IO String) where
  itemize contents = do
    cs <- sequence contents
    return ("<ul>" ++ unwords cs ++ "</ul>")
  enumerate contents = do
    cs <- sequence contents
    return ("<ol>" ++ unwords cs ++ "</ol>")
  item content = do
    c <- content
    return ("<li>" ++ c ++ "</li>")

instance Table (IO String) where
  table rows = do
    rs <- sequence rows
    return ("<table>" ++ concatMap (\x -> x) rs ++ "</table>")
  row cells = do
    cs <- sequence cells
    return ("<tr>" ++ concatMap (\x -> x ++ "") cs ++ "</tr>")
  cell content = do
    c <- content
    return ("<td>" ++ c ++ "</td>")
