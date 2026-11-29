module Lib (add, greet) where

add :: Int -> Int -> Int
add left right = left + right

greet :: String -> String
greet name = "hello, " ++ name
