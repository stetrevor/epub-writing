{-# LANGUAGE FlexibleInstances #-}
module ContentOpf where
import Prelude hiding (id)


class ContentOpf repr where
  contentOpf :: repr -> repr -> repr -> repr

instance ContentOpf (IO String) where
  contentOpf x y z = do
    metadata' <- x
    manifest' <- y 
    spine' <- z
    return $ "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n" ++
             "<package xmlns=\"http://www.idpf.org/2007/opf\" version=\"3.0\" unique-identifier=\"bookid\">\n" ++
             metadata' ++
             manifest' ++
             spine' ++
             "</package>\n"

class Metadata repr where
  title :: String -> repr
  language :: String -> repr
  identifier :: String -> String -> repr
  modified :: String -> repr
  metadata :: repr -> repr

instance Metadata (IO String) where
  title t = return $ "  <dc:title>" ++ t ++ "</dc:title>\n"
  language l = return $ "  <dc:language>" ++ l ++ "</dc:language>\n"
  identifier id1 val = return $ "  <dc:identifier id=\"" ++ id1 ++ "\">" ++ val ++ "</dc:identifier>\n"
  modified m = return $ "  <meta property=\"dcterms:modified\">" ++ m ++ "</meta>\n"
  metadata content = do
    content' <- content
    return $ "<metadata xmlns:opf=\"http://www.idpf.org/2007/opf\" xmlns:dc=\"http://purl.org/dc/elements/1.1/\">\n" ++ content' ++ "</metadata>\n"

class Manifest repr where
  id :: String -> repr
  href :: String -> repr
  mediaType :: String -> repr
  item :: repr -> repr -> repr -> repr
  manifest :: [repr] -> repr

instance Manifest (IO String) where
  id i = return $ "id=\"" ++ i ++ "\""
  href h = return $ "href=\"" ++ h ++ "\""
  mediaType m = return $ "media-type=\"" ++ m ++ "\""
  item i h m = do
    i' <- i
    h' <- h
    m' <- m
    return $ "  <item " ++ i' ++ " " ++ h' ++ " " ++ m' ++ "/>\n"
  manifest items = do
    items' <- sequence items
    return $ "<manifest>\n" ++ concat items' ++ "</manifest>\n"

class Spine repr where
  itemref :: String -> repr
  spine :: [repr] -> repr

instance Spine (IO String) where
  itemref ir = return $ "  <itemref idref=\"" ++ ir ++ "\"/>\n"
  spine irs = do
    irs' <- sequence irs
    return $ "<spine>\n" ++ concat irs' ++ "</spine>\n"
