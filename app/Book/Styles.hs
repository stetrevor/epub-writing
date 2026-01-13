{-# LANGUAGE TupleSections #-}
module Book.Styles where
import Style

flowingCss :: Style repr => repr Rule
flowingCss = r "@font-face" [
    ff "DrukWide"
    , nv "font-style" "normal"
    , fw "normal"
    , nv "src" "url(../fonts/DrukWide-Medium.ttf)"]
  # r "body" [ff "ui-serif, serif"]
  # r "h1, h2, h3" [fw "normal"]
  # r "h1" [
    nv "color" "#000000"
    , nv "text-align" "left"
    , fs "300.0%"
    , fw "600"
    , mt "8.0%"
    , mb "8.0%"
    , nv "hyphens" "none"]
  # r "p" [
    nv "text-align" "left"
    , fs "1em"
    , lh "1.3em"
  ]
  # r ".heading-with-text" [
    nv "break-inside" "avoid"
  ]
  # r "a" [
    nv "color" "#154DF9"
    , nv "text-decoration" "none"
  ]
  # r "audio" [
    nv "marign" "1.5em auto"
    , nv "width" "70%"
    , nv "display" "block"
  ]
  # r "video" [
    nv "display" "block"
    , m "1.5em auto"
    , nv "width" "80%"
    , nv "height" "auto !important"
  ]
  # r "aside" [
    nv "display" "inline"
  ]
  # r ".pagebreak" [
    nv "page-break-after" "always"
  ]
  # r ".coverpage" [
    nv "background-image" "linear-gradient(0deg, #0125FC, #0125FC)"
    , nv "height" "100vh"
    , nv "display" "flex"
    , nv "flex-direction" "column"
    , nv "justify-content" "start"
    , m "0"
  ]
  # r ".coverpage. h1" [
    ct
    , nv "font-variation-settings" "\"GRAD\" 0, \"opsz\" 80"
    , nv "background-color"  "#76C0F9"
    , nv "background-clip"  "text"
    , nv "text-align" "left"
    , fs "20vh"
    , lh "0%"
    , pl "12%"
    , pr "10%"
    , mt "0%"
    , mb "0%"
  ]
  # r ".coverpage h2" [
    nv "color" "transparent"
    , nv "background-color" "#76C0F9"
    , nv "background-clip" "text"
    , fs "4.2vh"
    , pl "12%"
    , pr "12%"
    , mt "0"
    , mb "0"
    ]
  # r ".titleContainer" [
    mt "20%"
  , nv "background-image" "linear-gradient(0deg, #0125FC, #0125FC)"
  ]
  # r "#title1a" [
    nv "background-image" "linear-gradient(0deg, #C0E2FC, white)"
  , mb "3%"
  ]

  # r "#title1b" [
  nv "background-image" "linear-gradient(0deg, #75C0F9, #B3DCFC)"
  , mb "3%"
  ]

  # r "#title2" [
    nv "background-image" "linear-gradient(0deg, #B6DEFC, white)"
  , mt "4em"
  ]

  # r "#title3" [
   nv "background-image" "linear-gradient(0deg, #96D0FB, #B7E0FC)"
  , mt "5%"
  ]

  # r ".coverpage p" [
    nv "color" "white"
  ]

  -- /* main content */
  # r ".bold" [
   fw "bold"
  ]

  # r ".italic" [
   nv "font-style" "italic"
  ]

  # r ".blueText" [
   nv "color" "#0125FC"
  ]
  # r " .chapter, .endnotes, .bibliography" [
   nv "text-align" "lef"
  ]

  # r ".endnotes:before, .bibliography:before" [
   fs "2em"
  ]

  # r ".chapter h2" [
   nv "color" "#000000"
  , fs "1.3em"
  , fw "normal"
  , nv "margin" "1em 0 .4em 0"
  ]

  # r ".chapter h3" [
   nv "color" "#000000"
  , fs "1.3em"
  , nv "margin" "1.5em 0 0.5em 0"
  , nv "padding" "0em"
  , fw "bold"
  , nv "text-align" "left"
  ]
  # r ".chapter h4" [
   fs "1em"
  , nv "margin" "1em 0 0 0"
  , nv "padding" "0em"
  , nv "-webkit-text-fill-color" "#000000"
  , nv "text-decoration-skip" "ink"
  ]

  # r ".styled > p:first-of-type:first-line" [
   fw "bold"
  ]

  # r ".chapter p.indented" [
   nv "margin" "1em 2em 0em 2em"
  ]

  # r ".chapter > p:first-of-type:first-letter" [
   nv "color" "#154DF9"
  , fw "bold"
  , fs "7.6em"
  , fll
  , nv "margin" "0.04em 0.02em 0.1em 0"
  , nv "line-height" "0.5em"
  ]

  # r "p.quote" [
   nv "font-style" "italic"
  , nv "color" "#154DF9"
  , fs "1.3em"
  , nv "line-height" "1.15em"
  , nv "margin" "1em auto 1em auto"
  , nv "width" "90%"
  , nv "text-indent" "0"
  , nv "text-align" "left"
  , nv "border-left" "0.2em"
  , nv "border-left-color" "blue"
  , nv "border-left-style" "solid"
  , pl "0.5em"
  ]

  # r "p.example" [
   nv "background-color" "#154DF9"
  , nv "width" "90%"
  , nv "padding" ".5em"
  , nv "margin" "1em auto auto auto"
  , nv "text-align" "center"
  , nv "text-indent" "0"
  , nv "page-break-inside" "avoid"
  , fs "1.2em"
  , nv "color" "white"
  ]

  -- /* Styles specific to dark mode */
  # query "@media (prefers-color-scheme: dark)" (
    r "p.example" [
      -- /* dark themes override background-color */
      nv "background-image" "linear-gradient(0deg, #154DF9, #154DF9)"
      , nv "outline" "blue"
      , nv "outline-width" "5px"
      , nv "outline-style" "solid"
        ]
    
    # r "table" [
    nv "border" "thin solid white !important"
      ]

    # r "th" [
    nv "border" "thin solid white !important"
    , nv "background-image" "linear-gradient(0deg, #56C1FF, #56C1FF)"
      ]

    # r "td" [
      nv "border" "thin solid white !important"
      ]
    )
  # r "p.system-font" [
   nv "font-family" "Courier New !important"
  ]

  # r "p.embedded-font" [
   nv "font-family" "DrukWide"
  , fs "1.0em"
  ]

  # r "p.indent-block" [
    nv "margin-left" "10%"
    , nv "margin-right" "10%"
    , mt "1em"
    ]

  # r ".sidebar" [
   nv "text-align" "justify"
  , nv "color" "white"
  , nv "background-color" "#154DF9"
  , nv "border" "thin solid black"
  , nv "width" "35%"
  , nv "padding" ".5em .7em .5em .7em"
  , nv "margin" ".4em !important"
  , flr
  ]

  # r ".sidebar h3" [
    nv "color" "white"
  , nv "margin-block-start" "0"
  ]

  # r "ol" [
   nv "margin" ".2em 0 1em 0"
  , nv "text-align" "left"
  ]

  # r "ul" [
   nv "margin" ".2em 0 1em 0"
  , nv "text-align" "left"
  ]

  # r ".header" [
   nv "font-style" "normal"
  , fw "bold"
  ]


  -- /* images */
  # r "img" [
   nv "padding" "0"
  , nv "margin" "0 auto"
  ]

  # r ".image" [
   mt "1em"
  ]

  # r "figure" [
   nv "text-align" "center"
  , fs "0.8em"
  , nv "margin-left" "10%"
  , nv "margin-right" "10%"
  ]

  -- /* table */
  -- /* tables should only be used for displaying data. Do not use tables to layout images */
  # r "table" [
   nv "margin" "1em auto"
  , nv "border-collapse" "collapse"
  , nv "border" "thin solid black"
  , nv "break-inside" "avoid"
  ]

  # r "th" [
   fw "normal"
  , nv "padding" ".5em"
  , nv "border" "thin solid black"
  , nv "background-color" "#56C1FF"
  ]

  # r "td" [
   nv "padding" ".5em"
  , nv "border" "thin solid black"
  ]
  -- /* bibliography */
  # r ".bibliography p" [
   pl "1em"
  , mb "0"
  , nv "text-indent" "-1em"
  , nv "text-align" "left"
  ]

demo :: Style repr => repr Rule
demo = r ".bibliography p" [
   pl "1em"
  , mb "0"
  , nv "text-indent" "-1em"
  , nv "text-align" "left"
  ]

balloon_dataCss :: Style repr => repr Rule
balloon_dataCss = 
  r "body" [
    ff "serif"
  , tal
  ] 
  # r ".leftImage" [
    flr
  , nv "width" "50%"
  , pl "1em"
  , pr "1em"
  ]
  # r ".chapter" [
    pl "5%"
  , pr "5%"
  ]
  # r "p" [
    fs "1.5em"
  ]
  # r ".chapter > p:first-of-type:first-letter" [
    nv "color" "#154DF9"
  , fw "bold"
  , fs "7.6em"
  , fll
  ]

fll :: (String, String)
fll = ("float", "left")

flr :: (String, String)
flr = ("float", "right")

tal :: (String, String)
tal = ("text-align", "left")

ct :: (String, String)
ct = ("color", "transparent")

lh :: t -> (String, t)
lh = ("line-height",)

m :: t -> (String, t)
m = ("margin",)

mt :: t -> (String, t)
mt = ("margin-top",)

mb :: t -> (String, t)
mb = ("margin-bottom",)

pl :: t -> (String, t)
pl = ("padding-left",)

pr :: t -> (String, t)
pr = ("padding-right",)

nv :: String -> String -> (String, String)
nv = (,)

ff :: b -> (String, b)
ff s = ("font-family", s)

fw :: b -> (String, b)
fw s = ("font-weight", s)

fs :: b -> (String, b)
fs s = ("font-size", s)

r :: Style repr => String -> [(String, String)] -> repr Rule
r s nvs = rule s .@ attrs nvs

attrs :: Style repr => [(String, String)] -> repr Attribution
attrs = foldr (#) empty . map (\(a, v) -> attribute a .= value v)
