{-# LANGUAGE TypeSynonymInstances #-}
{-# LANGUAGE FlexibleInstances #-}
module Html where

class Html repr where
  html :: String {- title -} -> repr -> repr

view :: String -> String
view = id 

instance Html (IO String) where
  html titleStr body = do
    b <- body
    return ("<!DOCTYPE html><html><head><title>" ++ titleStr ++ "</title><link rel=\"stylesheet\" type=\"text/css\" href=\"stylesheet.css\"></head><body>" ++ b ++ "</body></html>")
