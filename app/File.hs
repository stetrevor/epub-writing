{-# LANGUAGE FlexibleInstances #-}
module File where

class File repr where
  file :: String {- name -} -> repr -> repr


instance File (IO String) where
  file name content = do
    c <- content
    writeFile name c
    return name

run :: IO String -> IO String
run = id
