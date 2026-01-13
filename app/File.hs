module File where

class File repr where
  (#) :: repr a -> repr a -> repr a
  (.@) :: repr FileDescriptor -> repr Attribution -> repr FileDescriptor
  (.=) :: repr Attribute -> repr Value -> repr Attribution
  attribute :: String {- name -} -> repr Attribute
  value :: String {- value -} -> repr Value
  file :: String {- id -} -> repr FileDescriptor
  empty :: repr a

infixr 5 #
infixr 7 .@
infixr 8 .=

data FileDescriptor
data Attribution
data Attribute
data Value
