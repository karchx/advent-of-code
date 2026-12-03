module Day1 (solve1, solve2) where

import qualified Data.Map as M
import Data.List (sortBy)
import Data.Ord (comparing, Down(..))

type Dict = M.Map Int Int

frecuency :: [Int] -> Dict -> Dict
frecuency [] dict = dict
frecuency (x:xs) dict = frecuency xs (M.insertWith (+) x 1 dict)

solve1 :: [Int] -> Int
solve1 entry =
      product
    . take 3
    . map fst
    . sortBy (comparing $ (Down . snd))
    . M.toList
    $ frecuency entry M.empty

solve2 :: [Int] -> Int
solve2 entry =
      product
    . take 3
    . map fst
    . sortBy (comparing snd)
    . M.toList
    $ frecuency entry M.empty

