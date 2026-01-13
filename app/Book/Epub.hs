module Book.Epub where
import Book.Files (manifestFiles, otherFiles, attrs)
import File ( File((#), file, (.@)), FileDescriptor )
import Style (Style)
import Xml (Xml)

epub :: (File repr, Style repr, Xml repr)=> repr FileDescriptor
epub = file "Flow.epub" .@ attrs [
    ("path", "Flow.epub")
  , ("output-directory", ".output-flow.epub")
  , ("content-directory", "OEBPS")
  , ("meta-directory", "META-INF")
  , ("mimetype", "application/epub+zip")
  ]
  # manifestFiles
  # otherFiles

