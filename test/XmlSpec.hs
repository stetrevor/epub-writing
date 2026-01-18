{-# LANGUAGE OverloadedStrings #-}
module XmlSpec where

import Test.Hspec
import Xml (view, Xml (..))

spec :: Spec
spec = describe "view" $ do
    it "view empty == \"\"" $ do
      view (Xml.empty) `shouldBe` ""
    it "view dcl == \"<?xml version=\\\"1.0\\\"?>\"" $ do
      view (dcl Xml.empty) `shouldBe` "<?xml version=\"1.0\"?>"
    it "view (dcl e) == \"<?xml version=\\\"1.0\\\"?>\" <> view e" $ do
      view (dcl $ element "p") `shouldBe` "<?xml version=\"1.0\"?>" <> view (element "p")
    it "view (element \"p\") == \"<p/>\"" $ do
      view (element "p") `shouldBe` "<p/>"
    it "view (Xml.empty .+ attribute \"id\" .= value \"id1\") == \"id=\\\"id1\\\"\"" $ do
      view (Xml.empty .+ attribute "id" .= value "id1") `shouldBe` "id=\"id1\""
    it "view (attribute \"id\" .= value \"id1\" .+ Xml.empty) == \" id=\\\"id1\\\"\"" $ do
          view (Xml.empty .+ attribute "id" .= value "id1") `shouldBe` "id=\"id1\""
