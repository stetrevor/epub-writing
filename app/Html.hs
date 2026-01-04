{-# LANGUAGE TypeSynonymInstances #-}
{-# LANGUAGE FlexibleInstances #-}
module Html where

import Book (Chapter (..), List (..), Table (..))

class Html repr where
  html :: String {- title -} -> [String {- stylesheet links -}] -> repr -> repr

newtype HtmlRepr = HtmlRepr String

instance Chapter HtmlRepr where
  title str = HtmlRepr ("<h1>" ++ str ++ "</h1>")
  subtitle str = HtmlRepr ("<strong>" ++ str ++ "</strong>")
  heading str = HtmlRepr ("<h2>" ++ str ++ "</h2>")
  paragraph (HtmlRepr content) = HtmlRepr ("<p>" ++ content ++ "</p>")
  dropcap (HtmlRepr content) = HtmlRepr ("<div class=\"dropcap\">" ++ content ++ "</div>")
  text str = HtmlRepr str
  pre str = HtmlRepr ("<pre>" ++ str ++ "</pre>")
  emphasis content = HtmlRepr ("<em>" ++ content ++ "</em>")
  strong content = HtmlRepr ("<strong>" ++ content ++ "</strong>")
  box (HtmlRepr content) = HtmlRepr ("<div class=\"box\">" ++ content ++ "</div>")
  (HtmlRepr a) # (HtmlRepr b) = HtmlRepr (a ++ b)

instance List HtmlRepr where
  itemize contents = HtmlRepr ("<ul>" ++ concatMap (\(HtmlRepr x) -> x) contents ++ "</ul>")
  enumerate contents = HtmlRepr ("<ol>" ++ concatMap (\(HtmlRepr x) -> x) contents ++ "</ol>")
  item (HtmlRepr content) = HtmlRepr ("<li>" ++ content ++ "</li>")

instance Html HtmlRepr where
  html titleStr stylesheets (HtmlRepr body) =
    let styleLinks = concatMap (\link -> "<link rel=\"stylesheet\" href=\"" ++ link ++ "\">") stylesheets
    in HtmlRepr ("<!DOCTYPE html><html><head><title>" ++ titleStr ++ "</title>" ++ styleLinks ++ "</head><body>" ++ body ++ "</body></html>")

instance Table HtmlRepr where
  table rows = HtmlRepr ("<table>" ++ concatMap (\(HtmlRepr x) -> x) rows ++ "</table>")
  row cells = HtmlRepr ("<tr>" ++ concatMap (\(HtmlRepr x) -> x) cells ++ "</tr>")
  cell (HtmlRepr content) = HtmlRepr ("<td>" ++ content ++ "</td>")


view :: HtmlRepr -> String
view (HtmlRepr str) = str
