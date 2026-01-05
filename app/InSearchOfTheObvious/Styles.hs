module InSearchOfTheObvious.Styles where

import Styles (Styles (..), Attributes (..), (#), styleList)

styles :: (Styles repr, Attributes repr) => repr
styles = styleList [
  titleStyle $ fontFamily "sans-serif" # fontSize "2em" # fontWeight "bold",
  subtitleStyle $ fontStyle "italic" # fontSize "1.5em" # margin "0" "0" "1em" "0",
  -- bodyStyle $ fontSize "12pt",
  -- paragraphIndent $ indent "2em",
  paragraphStyle $ margin "0" "0" "1em" "0",
  boxStyle $ border "1px solid black" # margin "1em" "1em" "1em" "1em" # padding "1em" "1em" "1em" "1em"
  ]
