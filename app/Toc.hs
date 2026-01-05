{-# LANGUAGE FlexibleInstances #-}
module Toc where
import Html (Html(..))
import Chapter (Chapter(..))

class Toc repr where
    toc :: repr -> repr

instance Toc (IO String) where
    toc nav = do
      navContent <- nav
      return ("<nav epubtype=\"toc\">" ++ navContent ++ "</nav>")

tocXhtml :: (Toc repr, Html repr, Chapter repr) => repr -> repr
tocXhtml nav = html "Table of Contents" $ section (title "Table of Contents" # nav)
