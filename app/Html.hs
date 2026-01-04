{-# LANGUAGE TypeSynonymInstances #-}
{-# LANGUAGE FlexibleInstances #-}
module Html where

class Html repr where
  html :: String {- title -} -> [String {- stylesheet links -}] -> repr -> repr
