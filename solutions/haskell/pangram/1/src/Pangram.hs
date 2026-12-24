module Pangram (isPangram) where
import Data.List
import Data.Char

isPangram :: String -> Bool
isPangram text
  | null text = False
  | length (nub $ map toLower $ filter (`elem` allAlphabetics) text) == 26 = True
  | otherwise = False
  where
    allAlphabetics = ['a'..'z'] <> ['A'..'Z']

