module InSearchOfTheObvious.Styles where

import Styles (Styles (..), Attributes (..), (#))

styles :: (Styles repr, Attributes repr) => repr
styles = titleStyle (fontFamily "sans-serif" # fontSize "24pt" # fontWeight "bold")
          # bodyStyle (fontSize "12pt")
