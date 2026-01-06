{-# LANGUAGE FlexibleInstances #-}
module Base where

class Base repr where
  (#) :: repr -> repr -> repr

infixr 5 #

instance Base (IO String) where
  a # b = liftA2 (++) a b

instance Base [String] where
  a # b = a ++ b
