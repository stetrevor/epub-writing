{-# LANGUAGE FlexibleInstances #-}
module Epub where

class Epub repr where
  epub :: String {- asset folder -} -> repr -> repr
  containerXml :: repr
  opf :: repr -> repr -> repr -> repr
  metadata :: repr -> repr
  manifest :: repr -> repr
  spine :: repr -> repr
  title :: String -> repr
  language :: String -> repr
  identifier :: String -> repr
  modified :: String -> repr
  creator :: String -> repr
  rights :: String -> repr
  ibooksVersion :: String -> repr
  ibooksSpecifiedFonts :: Bool -> repr
  cover :: String {- manifest id -} -> repr
  mitem :: String {- media type -} -> String {- id -} -> String {- href -} -> repr -> repr
  mitemp :: String {- properties -} -> String {- media type -} -> String {- id -} -> String {- href -} -> repr -> repr
  itemref :: String {- id ref -} -> Bool {- linear -} -> repr
