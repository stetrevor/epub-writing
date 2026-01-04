{-# LANGUAGE TypeSynonymInstances #-}
{-# LANGUAGE FlexibleInstances #-}

module View where
import Book (Chapter (..), List (..))
import Html (Html (..))

newtype HtmlRepr = HtmlRepr String

instance Chapter HtmlRepr where
  heading str = HtmlRepr ("<h1>" ++ str ++ "</h1>")
  subtitle str = HtmlRepr ("<strong>" ++ str ++ "</strong>")
  subheading str = HtmlRepr ("<h2>" ++ str ++ "</h2>")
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
  html title stylesheets (HtmlRepr body) =
    let styleLinks = concatMap (\link -> "<link rel=\"stylesheet\" href=\"" ++ link ++ "\">") stylesheets
    in HtmlRepr ("<!DOCTYPE html><html><head><title>" ++ title ++ "</title>" ++ styleLinks ++ "</head><body>" ++ body ++ "</body></html>")

view :: HtmlRepr -> String
view (HtmlRepr str) = str
