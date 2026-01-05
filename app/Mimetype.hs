module Mimetype where
import File (File (..))
import Chapter (Chapter (..))

mimetype :: (File repr, Chapter repr) => repr
mimetype = file "mimetype" (text "application/epub+zip")
