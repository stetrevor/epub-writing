module Main where
import Epub (genEpub)
import Book.Epub (metadata, sps, assets, xhtmls)

main :: IO ()
main = genEpub "demo" metadata assets xhtmls sps
