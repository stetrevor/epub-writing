module ContainerXml where
import Chapter (Chapter (..))
import File (File (..))

containerXml :: (File repr, Chapter repr) => repr
containerXml = file "META-INF/container.xml" $ text $ "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n" ++
  "<container version=\"1.0\" xmlns=\"urn:oasis:names:tc:opendocument:xmlns:container\">\n" ++
  "  <rootfiles>\n" ++
  "    <rootfile full-path=\"OEBPS/content.opf\" media-type=\"application/oebps-package+xml\"/>\n" ++
  "  </rootfiles>\n" ++
  "</container>\n"
