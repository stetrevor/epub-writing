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

class Xhtml repr where
  xhtml :: String -> repr -> repr

instance Xhtml (IO String) where
  xhtml titleStr body = do
    b <- body
    return ("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<html xmlns=\"http://www.w3.org/1999/xhtml\" xmlns:epub=\"http://www.idpf.org/2007/ops\">\n<head><meta charset=\"UTF-8\" />\n<title>" ++ titleStr ++ "</title>\n<link rel=\"stylesheet\" type=\"text/css\" href=\"stylesheet.css\" />\n</head>\n<body>\n" ++ b ++ "\n</body>\n</html>")
