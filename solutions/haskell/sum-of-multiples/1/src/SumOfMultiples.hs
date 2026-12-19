module SumOfMultiples (sumOfMultiples) where

sumOfMultiples :: [Integer] -> Integer -> Integer
sumOfMultiples factors limit =
  sum (removeDuplicates (getfactors factors limit))
  where
    removeDuplicates [] = []
    removeDuplicates (x:xs) = x : removeDuplicates (filter (/= x) xs)
    getfactors xs n = [y | x <- xs, y <- [0..n-1], x /= 0 && y `mod` x == 0]
