module Main where
import Run (createEpub)
import Book (book)

main :: IO ()
main = createEpub book
