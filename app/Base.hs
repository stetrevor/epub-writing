{-# LANGUAGE FlexibleInstances #-}
module Base where

class Base repr where
  (#) :: repr -> repr -> repr

infixr 5 #

instance Base [String] where
  a # b = a ++ b

instance Base String where
  a # b = a ++ b

curly :: String -> String -> String
curly p s = p ++ " {" ++ s ++ "}\n"

tag :: String -> String -> String
tag t s = "<" ++ t ++ ">" ++ s ++ "</" ++ t ++ ">\n"

div :: String -> String -> String
div cls s = "<div class=\"" ++ cls ++ "\">" ++ s ++ "</div>\n"
