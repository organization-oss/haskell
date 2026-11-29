module Main (main) where

import Lib (add, greet)

main :: IO ()
main = do
  if add 2 3 == 5 then pure () else error "add failed"
  if add (-1) 1 == 0 then pure () else error "negative add failed"
  if greet "x" == "hello, x" then pure () else error "greet failed"
  putStrLn "haskell tests ok"
