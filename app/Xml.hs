{-# LANGUAGE LambdaCase #-}
{-# LANGUAGE DataKinds #-}
{-# LANGUAGE KindSignatures #-}
{-# LANGUAGE PolyKinds #-}
{-# LANGUAGE TupleSections #-}
{-# LANGUAGE InstanceSigs #-}
module Xml where

class Xml repr where
  doc :: repr Element -> repr Element
  (#) :: repr a -> repr a -> repr a
  (.>) :: repr Element {- parent -} -> repr Element {- child -} -> repr Element
  (.@) :: repr Element -> repr Attribution -> repr Element
  (.=) :: repr Attribute -> repr Value -> repr Attribution
  element :: String {- name -} -> repr Element
  attribute :: String {- name -} -> repr Attribute
  value :: String {- value -} -> repr Value
  string :: String -> repr Element
  empty :: repr a

data Element
data Attribution
data Attribute
data Value
data EA = EAE Element | EAA Attribution
data EV = EVE Element | EVV Value

infixr 5 #
infixr 6 .>
infixr 7 .@
infixr 8 .=

newtype S a = S (String {- name -}, String {- attribution -}, String {- children -}) deriving Show

view :: S a -> String
view (S (n, nvs, c)) 
  | null c = "<" ++ n ++ nvs' ++ "/>"
  | null n = c
  | otherwise = "<" ++ n ++ nvs' ++ ">" ++ c ++ "</" ++ n ++ ">"
  where
    nvs' = if null nvs then "" else " " ++ nvs

instance Xml S where
  doc a = S ("", "", "<?xml version=\"1.0\"?>" ++ view a)
  a@(S (_, a2, _)) # b@(S (_, b2, _)) = S ("", nvs a2 b2, view a ++ view b)
    where
      nvs "" y = y
      nvs x "" = x
      nvs x y = x ++ " " ++ y
  S (a1, a2, _) .> b = S (a1, a2, view b)
  S (a1, _, a3) .@ S (_, b2, _) = S (a1, b2, a3)
  (.=) :: S Attribute -> S Value -> S Attribution
  S (_, _, a) .= S (_, _, b) = S ("", a ++ "=\"" ++ b ++ "\"", "")
  element n = S (n, "", "")
  attribute = S . ("", "", )
  value = S . ("", "", )
  string = S . ("", "", )
  empty = S ("", "", "")

attrs :: Xml repr => [(String {- attribute -}, String {- value -})] -> repr Attribution
attrs = foldr1 (#) . map (\(a, v) -> attribute a .= value v)
