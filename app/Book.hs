module Book where
import Epub (Epub (..))
import Doc (Doc(..))
import Base ( Base(..) )
import Styles ( Attributes(fontFamily), Styles(titleStyle) )
import Journal_2026_01_07 (doc)

-- Those are the visible interfaces
book :: (Epub repr, Doc repr, Base repr, Styles repr, Attributes repr) => repr
book = epub "Journal" $ 
  (opf 
    (metadata (Epub.title "Journal" # language "en" # identifier "urn:uuid:12345678-1234-1234-1234-123456789012" # modified "2024-06-01T12:00:00Z" # creator "John Cole"))
    (manifest $ (mitem "Journal_2026_01_07" "application/xhtml+xml" $ xhtmlf "Journal_2026_01_07.xhtml" (xhtml "Journal: 2026/01/07" doc)) # 
      (mitem "css" "text/css" $ stylesheet (titleStyle (fontFamily "sans-serif"))) # toc)
    (spine $ idref "Journal_2026_01_07"))
  # containerxml
