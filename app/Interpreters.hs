{-# LANGUAGE TupleSections #-}
module Interpreters where
import qualified Xml
import qualified Style
import qualified File

type IsXml = Bool
newtype Xmls repr a = Xmls { unXmls :: (IsXml, repr a) }

instance File.File repr => File.File (Xmls repr) where
  Xmls (a1, a2) # Xmls (b1, b2) = Xmls (a1 || b1, a2 File.# b2)
  Xmls (_, a2) .@ Xmls (True, b2) = Xmls (True, a2 File..@ b2)
  _ .@ _ = Xmls (False, File.empty)
  Xmls (a1, a2) .= Xmls (b1, b2) = Xmls (a1 || b1, a2 File..= b2)
  attribute s = Xmls (False, File.attribute s)
  value s = case s of
    "application/xhtml+xml" -> Xmls (True, File.value s)
    "application/xml" -> Xmls (True, File.value s)
    _ -> Xmls (False, File.value s)
  file s = Xmls (False, File.file s)
  empty = Xmls (False, File.empty)
  cssContent _ = Xmls (False, File.empty)
  xmlContent e = Xmls (True, File.xmlContent (xmls e))

instance Xml.Xml repr => Xml.Xml (Xmls repr) where
  doc e = Xmls (True, Xml.doc (xmls e))
  a # b = Xmls (True, xmls a Xml.# xmls b)
  a .> b = Xmls (True, xmls a Xml..> xmls b)
  a .@ b = Xmls (True, xmls a Xml..@ xmls b)
  a .= b = Xmls (True, xmls a Xml..= xmls b)
  element = Xmls . (True, ) . Xml.element
  attribute = Xmls . (True, ) . Xml.attribute
  value = Xmls . (True, ) . Xml.value
  string s = Xmls (True, Xml.string s)
  empty = Xmls (True, Xml.empty)

instance Style.Style repr => Style.Style (Xmls repr) where
  a # b = Xmls (False, xmls a Style.# xmls b)
  a .@ b = Xmls (False, xmls a Style..@ xmls b)
  a .= b = Xmls (False, xmls a Style..= xmls b)
  rule = Xmls . (False, ) . Style.rule
  attribute = Xmls . (False, ) . Style.attribute
  value = Xmls . (False, ) . Style.value
  empty = Xmls (False, Style.empty)
  query s = Xmls . (False, ) . Style.query s . xmls

xmls :: Xmls repr a -> repr a
xmls = snd . unXmls

newtype S1 = S1 {}

-- getContainerXmlInfo :: Xmls a -> [(FilePath, String)]
-- getContainerXmlInfo e = let
--   (a, b, c, d) = unCXI e in (joinPath [a, b, c], d)

-- type IndentLevel = Int

-- newtype S a = S { unS :: IndentLevel -> (String {- name -}, String {- attribution -}, String {- children -}) }

-- indent :: Int -> String
-- indent n = concat (replicate n "    ")

-- instance File.File S where
--   a # b = S $ \i -> let
--     a'@(_, a2, _) = unS a i
--     b'@(_, b2, _) = unS b i
--     nvs "" y = y
--     nvs x "" = x
--     nvs x y = x ++ "\n" ++ y in ("", nvs a2 b2, view (S (const a')) <> view (S $ const b'))
--   a .@ b = S $ \i -> let
--     (a1, _, a3) = unS a i
--     (_, b2, _) = unS b i in (a1, b2, a3)
--   a .= b = S $ \i -> let 
--       (_, _, a') = unS a i
--       (_, _, b') = unS b i in ("",  a' ++ ": " ++ b' ++ "\n", "")
--   attribute = S . const . ("", "", )
--   value = S . const . ("", "", )
--   file n = S $ const (n, "", "")
--   empty = S $ const ("", "", "")
--   cssContent e = S $ \i -> let (_, _, s) = unS e i in ("", "", s)
--   xmlContent e = S $ \i -> let (_, _, s) = unS e i in ("", "", s)

-- view :: S a -> String
-- view e
--   | null c = "<" ++ n ++ nvs' ++ "/>"
--   | null n = c
--   | otherwise = "<" ++ n ++ nvs' ++ ">" ++ c ++ "</" ++ n ++ ">"
--   where
--     nvs' = if null nvs then "" else " " ++ nvs
--     (n, nvs, c) = (unS e) 0

-- instance Style.Style S where
--   a # b = S $ \i -> let
--     a'@(_, a2, _) = unS a i
--     b'@(_, b2, _) = unS b i
--     nvs "" y = y
--     nvs x "" = x
--     nvs x y = x ++ "\n" ++ y in ("", nvs a2 b2, view (S (const a')) <> view (S $ const b'))
--     a .@ b = S $ \i -> let
--     (a1, _, a3) = unS a i
--     (_, b2, _) = unS b i in (a1, b2, a3)
--     r .@ nvs = S $ \i -> unS r i ++ " {\n" ++ unS nvs (i + 1) ++ indent i ++ "}\n"
--   n .= v = S $ \i -> unS n i ++ ": " ++ unS v i ++ ";\n"
--   rule s = S $ \i -> indent i ++ s
--   attribute s = S $ \i -> indent i ++ s
--   value = S . const
--   empty = S $ const ""
--   query s r = S $ \i -> indent i ++ s ++ " {\n" ++ unS r (i + 1) ++ indent i ++ "}\n" 
  
-- instance Xml.Xml S where
--   doc a = S ("", "", "<?xml version=\"1.0\"?>" ++ view a)
--   a@(S (_, a2, _)) # b@(S (_, b2, _)) = S ("", nvs a2 b2, view a ++ view b)
--     where
--       nvs "" y = y
--       nvs x "" = x
--       nvs x y = x ++ " " ++ y
--   S (a1, a2, _) .> b = S (a1, a2, view b)
--   S (a1, _, a3) .@ S (_, b2, _) = S (a1, b2, a3)
--   S (_, _, a) .= S (_, _, b) = S ("", a ++ "=\"" ++ b ++ "\"", "")
--   element n = S (n, "", "")
--   attribute = S . ("", "", )
--   value = S . ("", "", )
--   string = S . ("", "", )
--   empty = S ("", "", "")
