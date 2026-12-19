module Acronym (abbreviate) where
import Data.Char (isLower, isUpper, toUpper)

abbreviate :: String -> String
abbreviate xs = map toUpper $ foldl (\acc w -> acc ++ pickChar w) [] (splitText xs)
  where
    splitText = split' . replaceDashWithSpace
      where
        replaceDashWithSpace = map (\c -> if c == '-' then ' ' else c)
        split' [] = [""]
        split' (c : cs)
          | c == ' ' = "" : rest
          | otherwise = (c : head rest) : tail rest
          where
            rest = split' cs
    pickChar [] = []
    pickChar (x : xs)
      | all isUpper (x : xs) = [x]
      | all isLower (x : xs) = [x]
      | otherwise = foldl (\acc c -> if isUpper c then acc ++ [c] else acc) [] (x : xs)
