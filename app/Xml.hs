{-# LANGUAGE LambdaCase #-}
{-# LANGUAGE DataKinds #-}
{-# LANGUAGE KindSignatures #-}
{-# LANGUAGE PolyKinds #-}
{-# LANGUAGE TupleSections #-}
module Xml where

class Xml repr where
  doc :: repr Element -> repr Element
  (#) :: repr a -> repr a -> repr a
  (.>) :: repr Element {- parent -} -> repr Element {- child -} -> repr Element
  (.@) :: repr Element -> repr Attribution -> repr Element
  (.=) :: repr Attribute -> repr Value -> repr Attribution
  element :: String {- name -} -> repr Element
  attribute :: String {- name -} -> repr Attribute
  string :: String {- name -} -> repr Value

data Element
data Attribution
data Attribute
data Value

infixr 5 #
infixr 6 .>
infixr 9 .@
infixr 9 .=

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
  a@(S (a1, a2, _)) # b@(S (b1, b2, _)) | null a1 || null b1 = S ("", a2 ++ " " ++ b2, "")
    | otherwise = S ("", "", view a ++ view b)
  S (a1, a2, _) .> b = S (a1, a2, view b)
  S (a1, _, a3) .@ S (_, b2, _) = S (a1, b2, a3)
  S (_, _, a) .= S (_, _, b) = S ("", a ++ "=\"" ++ b ++ "\"", "")
  element n = S (n, "", "")
  attribute = S . ("", "", )
  string = S . ("", "", )
