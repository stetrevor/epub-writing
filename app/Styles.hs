module Styles where

class Styles repr where
  style :: String -> [repr] -> repr
  attr :: String -> String -> repr
