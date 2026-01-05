{-# LANGUAGE FlexibleInstances #-}
module Toc where
import Chapter (Chapter(..))
import File (Xhtml (..))

class Toc repr where
    toc :: repr -> repr

instance Toc (IO String) where
    toc nav = do
      navContent <- nav
      return ("<nav epubtype=\"toc\">" ++ navContent ++ "</nav>")

tocXhtml :: (Toc repr, Xhtml repr, Chapter repr) => repr -> repr
tocXhtml nav = xhtml "Table of Contents" $ section (title "Table of Contents" # nav)
