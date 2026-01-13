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

type IndentLevel = Int

newtype S a = S { unS :: IndentLevel -> String }

instance Style S where
  a # b = S $ \i -> unS a i ++ unS b i
  r .@ nvs = S $ \i -> unS r i ++ " {\n" ++ unS nvs (i + 1) ++ indent i ++ "}\n"
  n .= v = S $ \i -> unS n i ++ ": " ++ unS v i ++ ";\n"
  rule s = S $ \i -> indent i ++ s
  attribute s = S $ \i -> indent i ++ s
  value = S . const
  empty = S $ const ""
  query s r = S $ \i -> indent i ++ s ++ " {\n" ++ unS r (i + 1) ++ indent i ++ "}\n" 
  

indent :: Int -> String
indent n = concat (replicate n "    ")

view :: S a -> String
view (S a) = a 0
