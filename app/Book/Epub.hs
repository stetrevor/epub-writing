{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE NamedFieldPuns #-}
module Book.Epub where
import System.Directory (createDirectoryIfMissing, copyFile, listDirectory, doesDirectoryExist, removeDirectoryRecursive, removeFile)
import Codec.Archive.Zip (createArchive, addEntry, CompressionMethod (..), mkEntrySelector, packDirRecur, withArchive)
import System.FilePath (takeDirectory, (</>))
import Control.Monad (forM_)
import Book.Xmls (containerXml, opf, balloon_dataXhtml, bibliographyXhtml, chapter1Xhtml, chapter2Xhtml, coverXhtml, endnotesXhtml, tocXhtml, attrs)
import Xml (view, Xml (..), Element)
import Data.Text (Text)
import qualified Data.Text as T
import Data.Text.IO as T

-- TODO: fix encoding, fix toc

assets :: [Asset]
assets = [
      audioA "aud1" "audio/Hot_Air_Audio.m4a"
    , fontA "font-DrukWide" "fonts/DrukWide-Medium.ttf"
    , pngA "img3" "images/balloon_data.png"
    , pngA "img-chart" "images/chart.png"
    , pngA "cover-image" "images/cover-image.png"
    , jpgA "frequency" "images/frequency.jpg"
    , jpgA "img2" "images/hot_air_balloon.jpg"
    , pngA "img4" "images/inflating-poster-image.png"
    , pngA "img5" "images/luftschiffahrt-poster.png"
    , pdfA "pdf" "pdf/luftschiffahrt.pdf"
    , videoA "vid1" "video/inflating-balloon.mp4"
    , cssA "css-cht" "css/balloon_data.css"
    , cssA "css-flo" "css/flowing.css"
    ]

data Asset = Asset { aid :: Text, ahref :: Text, amt :: Text }

cssA :: Text -> Text -> Asset
cssA aid ahref = Asset { aid, ahref, amt = "text/css" } 

fontA :: Text -> Text -> Asset
fontA aid ahref = Asset { aid, ahref, amt = "application/x-font-ttf" } 

audioA :: Text -> Text -> Asset
audioA aid ahref = Asset { aid, ahref, amt = "audio/mp4" } 

videoA :: Text -> Text -> Asset
videoA aid ahref = Asset { aid, ahref, amt = "video/mp4" } 

pdfA :: Text -> Text -> Asset
pdfA aid ahref = Asset { aid, ahref, amt = "application/pdf" } 

jpgA :: Text -> Text -> Asset
jpgA aid ahref = Asset { aid, ahref, amt = "image/jpeg" } 

pngA :: Text -> Text -> Asset
pngA aid ahref = Asset { aid, ahref, amt = "image/png" } 

assetXml :: Xml repr => Asset -> repr Element
assetXml x = element "item" .@ attrs [("id", aid x), ("href", ahref x), ("media-type", amt x)]

data XhtmlFile = XhtmlFile { xid :: Text, xhref :: Text, xp :: Maybe Text, xtext :: Text }

xhtmlA :: Text -> Text -> Text -> XhtmlFile
xhtmlA xid xhref xtext = XhtmlFile { xid, xhref, xtext, xp = Nothing }

xhtmlA' :: Text -> Text -> Text -> Text -> XhtmlFile
xhtmlA' xid xhref xp xtext = XhtmlFile { xid, xhref, xtext, xp = Just xp }

xhtmlXml :: Xml repr => XhtmlFile -> repr Element
xhtmlXml x = let
    p = case xp x of
        Nothing -> []
        Just v -> [("properties", v)]
    in element "item" .@ attrs ([("id", xid x), ("href", xhref x), ("media-type", "application/xhtml+xml")] ++ p)

xhtmls :: [XhtmlFile]
xhtmls = [
    xhtmlA "chart" "balloon_data.xhtml" $ view balloon_dataXhtml
    , xhtmlA "bib" "bibliography.xhtml" $ view bibliographyXhtml
    , xhtmlA' "chapter1" "chapter1.xhtml" "svg" $ view chapter1Xhtml
    , xhtmlA "chapter2" "chapter2.xhtml" $ view chapter2Xhtml
    , xhtmlA "cover" "cover.xhtml" $ view coverXhtml
    , xhtmlA "end" "endnotes.xhtml" $ view endnotesXhtml
    , xhtmlA' "toc" "toc.xhtml" "nav" $ view tocXhtml
    ]

gen :: String {- output epub name -} -> [Asset] -> [XhtmlFile] -> IO ()
gen n as xs = do
  -- Create output directory
  createDirectoryIfMissing True ".output-epub"
  removeAllFilesUnderDir ".output-epub"

  -- Copy files
  mapM_ (copy "./app/assets" ".output-epub/OEBPS" . T.unpack . ahref) as
  genContainerXml
  mapM_ (uncurry genF) [("content.opf", view (opf (foldr (#) Xml.empty (map assetXml as <> map xhtmlXml xs))))]
  mapM_ (\x -> genF (xhref x) (xtext x)) xs
  s <- mkEntrySelector "mimetype"
  let
    p :: String
    p = ".output-epub" </> (n <> ".epub")
  createArchive p (addEntry Store "application/epub+zip" s)
  withArchive p (packDirRecur Deflate mkEntrySelector ".output-epub")

genF :: Text -> Text -> IO ()
genF h c = createFileWithDirs (".output-epub/OEBPS" </> T.unpack h) c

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
