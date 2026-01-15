{-# LANGUAGE OverloadedStrings #-}
module Book.Epub where
import System.Directory (createDirectoryIfMissing, copyFile, listDirectory, doesDirectoryExist, removeDirectoryRecursive, removeFile)
import Codec.Archive.Zip (createArchive, addEntry, CompressionMethod (..), mkEntrySelector, packDirRecur, withArchive)
import System.FilePath (takeDirectory, (</>))
import Control.Monad (forM_)
import Book.Xmls (containerXml, opf, balloon_dataXhtml, bibliographyXhtml, chapter1Xhtml, chapter2Xhtml, coverXhtml, endnotesXhtml, tocXhtml)
import Xml (view)
import Data.Text (Text)
import Data.Text.IO as T

-- TODO: fix encoding, fix toc

assets :: [String]
assets = [
      "audio/Hot_Air_Audio.m4a"
    , "fonts/DrukWide-Medium.ttf"
    , "images/balloon_data.png"
    , "images/chart.png"
    , "images/cover-image.png"
    , "images/frequency.jpg"
    , "images/hot_air_balloon.jpg"
    , "images/inflating-poster-image.png"
    , "images/luftschiffahrt-poster.png"
    , "pdf/luftschiffahrt.pdf"
    , "video/inflating-balloon.mp4"
    , "css/balloon_data.css"
    , "css/flowing.css"
    ]

gen :: String {- output epub name -} -> IO ()
gen n = do
  -- Create output directory
  createDirectoryIfMissing True ".output-epub"
  removeAllFilesUnderDir ".output-epub"

  -- Copy files
  mapM_ (copy "./app/assets" ".output-epub/OEBPS") assets
  genContainerXml
  mapM_ (uncurry genF) [("content.opf", view opf)
    , ("balloon_data.xhtml", view balloon_dataXhtml)
    , ("bibliography.xhtml", view bibliographyXhtml)
    , ("chapter1.xhtml", view chapter1Xhtml)
    , ("chapter2.xhtml", view chapter2Xhtml)
    , ("cover.xhtml", view coverXhtml)
    , ("endnotes.xhtml", view endnotesXhtml)
    , ("toc.xhtml", view tocXhtml)
    ]
  s <- mkEntrySelector "mimetype"
  let
    p :: String
    p = ".output-epub" </> (n <> ".epub")
  createArchive p (addEntry Store "application/epub+zip" s)
  withArchive p (packDirRecur Deflate mkEntrySelector ".output-epub")

genF :: String -> Text -> IO ()
genF h c = createFileWithDirs (".output-epub/OEBPS" </> h) c

copy :: String {- source dir -} -> String {- destination dir -} -> String {- source path -} -> IO ()
copy sd dd s = copyFileCreateDir (sd ++ "/" ++ s) (dd ++ "/" ++ s)

-- | Copies a file to a destination, creating the destination directory
-- and any missing parent directories along the way.
copyFileCreateDir :: FilePath -> FilePath -> IO ()
copyFileCreateDir sourcePath destinationPath = do
    let destDir = takeDirectory destinationPath
    -- Create the directory (and parents) if they don't exist
    createDirectoryIfMissing True destDir
    -- Copy the file
    copyFile sourcePath destinationPath

genContainerXml :: IO ()
genContainerXml = createFileWithDirs ".output-epub/META-INF/container.xml" (view containerXml)

-- | Removes all files and subdirectories within a given directory 'dir', 
--   but keeps 'dir' itself.
removeAllFilesUnderDir :: FilePath -> IO ()
removeAllFilesUnderDir dir = do
    contents <- listDirectory dir
    forM_ contents $ \item -> do
        let fullPath = dir </> item
        isDir <- doesDirectoryExist fullPath
        if isDir
            -- Recursively remove directory contents. Symlinks within are removed without affecting targets.
            then removeDirectoryRecursive fullPath
            -- Remove file
            else removeFile fullPath
    -- Catches potential errors if something disappears during the process (e.g., race condition)
    -- `catch` (\e -> putStrLn $ "Error during removal: " ++ show (e :))

createFileWithDirs :: FilePath -> Text -> IO ()
createFileWithDirs filePath content = do
    let dir = takeDirectory filePath
    -- Create parent directories recursively (first argument True)
    createDirectoryIfMissing True dir
    -- Write the file (will create the file if it doesn't exist)
    T.writeFile filePath content
