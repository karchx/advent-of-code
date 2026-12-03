module Main (main) where

import Day1

parse :: String -> [String]
parse = lines

-- parseNumber :: String -> Int
-- parseNumber s = read s :: Int

parseNumber' :: [String] -> [Int]
parseNumber' = map read 

main :: IO ()
main = do
    rawInput <- readFile "../input/day1_2.txt"
    let entry = (parseNumber' . parse) rawInput
    print $ solve2 entry
