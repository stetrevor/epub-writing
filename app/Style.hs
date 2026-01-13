{-# LANGUAGE TupleSections #-}
module Style where

class Style repr where
  (#) :: repr a -> repr a -> repr a
  (.@) :: repr Rule -> repr Attribution -> repr Rule
  (.=) :: repr Attribute -> repr Value -> repr Attribution
  rule :: String -> repr Rule
  attribute :: String -> repr Attribute
  value :: String -> repr Value
  empty :: repr a
  query :: String -> repr Rule -> repr Rule

infixr 5 #
infixr 7 .@
infixr 8 .=

data Rule
data Attribution
data Attribute
data Value
