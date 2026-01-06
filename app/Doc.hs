{-# LANGUAGE FlexibleInstances #-}
module Doc where

class Doc repr where
  empty :: repr
  nav :: repr -> repr
  enumerate :: [repr] -> repr
  item :: repr -> repr
  link :: String {- href -} -> String {- label -} -> repr

instance Doc [String] where
  empty = []
  nav items = ["<nav>" ++ concat items ++ "</nav>"]
  enumerate items = ["<ol>"] ++ concat items ++ ["</ol>"]
  item xs = ["<li>" ++ concat xs ++ "</li>"]
  link href label = ["<a href=\"" ++ href ++ "\">" ++ label ++ "</a>"]
