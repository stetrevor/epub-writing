{-# LANGUAGE LambdaCase #-}
{-# LANGUAGE InstanceSigs #-}
module File where
import qualified Style
import qualified Xml

class File repr where
  (#) :: repr a -> repr a -> repr a
  (.@) :: repr FileDescriptor -> repr Attribution -> repr FileDescriptor
  (.=) :: repr Attribute -> repr Value -> repr Attribution
  attribute :: String {- name -} -> repr Attribute
  value :: String {- value -} -> repr Value
  file :: String {- id -} -> repr FileDescriptor
  empty :: repr a
  cssContent :: repr Style.Rule -> repr Value
  xmlContent :: repr Xml.Element -> repr Value

infixr 5 #
infixr 7 .@
infixr 8 .=

data FileDescriptor
data Attribution
data Attribute
data Value

-- Generated files
newtype FG repr a = FG { unFG :: (Bool, repr a) }

instance File repr => File (FG repr) where
  FG (a1, a2) # FG (b1, b2) = FG (a1 || b1, a2 # b2)
  FG (_, a2) .@ FG (True, b2) = FG (True, a2 .@ b2)
  _ .@ _ = FG (False, empty)
  FG (a1, a2) .= FG (b1, b2) = FG (a1 || b1, a2 .= b2)
  attribute s = FG (False, attribute s)
  value s = case s of
    "application/xhtml+xml" -> FG (True, value s)
    "application/xml" -> FG (True, value s)
    "text/css" -> FG (True, value s)
    _ -> FG (False, value s)
  file s = FG (False, file s)
  empty = FG (False, empty)
  cssContent c = FG (False, cssContent (filesGen c))
  xmlContent c = FG (False, xmlContent (filesGen c))

filesGen :: FG repr a -> repr a
filesGen = snd . unFG
