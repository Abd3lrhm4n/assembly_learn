module Grains (square, total) where

square :: Integer -> Maybe Integer
square n 
  | n < 1 = Nothing
  | n > 64 = Nothing
  | otherwise = Just (foldl (\acc _ -> acc * 2) 1 [1 .. (n - 1)])

total :: Integer
total = sum (map calCell [1 .. 64])
  where
    calCell n = (foldl (\acc _ -> acc * 2) 1 [1 .. (n - 1)])

