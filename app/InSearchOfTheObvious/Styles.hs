module InSearchOfTheObvious.Styles where

import Styles (Styles (..), Attributes (..), (#), styleList)

styles :: (Styles repr, Attributes repr) => repr
styles = styleList [
  titleStyle $ fontFamily "sans-serif" # fontSize "24pt" # fontWeight "bold",
  bodyStyle $ fontSize "12pt",
  boxStyle $ border "1px solid black" # margin "10px" "10px" "10px" "10px" # padding "10px" "10px" "10px" "10px"
  ]
