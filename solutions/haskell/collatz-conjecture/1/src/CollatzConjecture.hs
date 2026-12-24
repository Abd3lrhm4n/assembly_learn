module CollatzConjecture (collatz) where

collatz :: Integer -> Maybe Integer
collatz n = proccess n 0 
  where
    proccess n count
      | n < 1 = Nothing
      | n == 1 = Just count
      | otherwise =
          if even n
            then proccess (n `div` 2) (count + 1)
            else proccess (3 * n + 1) (count + 1)
