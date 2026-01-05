{-# LANGUAGE FlexibleInstances #-}
module File where
import System.FilePath (takeDirectory)
import System.Directory (createDirectoryIfMissing, renameFile)

class File repr where
  file :: String {- name -} -> repr -> repr
  directory :: String {- name -} -> repr -> repr

instance File (IO String) where
  file name content = do
    c <- content
    writeFileAndCreateDir name c
    return name
  directory dir name = do
    name' <- name
    let path = dir ++ "/" ++ name'
    let dirPath = takeDirectory path
    createDirectoryIfMissing True dirPath
    renameFile name' path
    return path

writeFileAndCreateDir :: FilePath -> String -> IO ()
writeFileAndCreateDir name content = do
  let dir = takeDirectory name
  createDirectoryIfMissing True dir
  writeFile name content

run :: IO String -> IO String
run = id
