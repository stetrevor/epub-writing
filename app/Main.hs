module Main where
import Epub (genEpub)
import Book.Epub (output, metadata, sps, assets, xhtmls)

main :: IO ()
main = genEpub output metadata assets xhtmls sps
