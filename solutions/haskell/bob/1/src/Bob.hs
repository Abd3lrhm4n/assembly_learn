module Bob (responseFor) where
import Data.Char
import Data.String

responseFor :: String -> String
responseFor xs
  | isSilence xs = "Fine. Be that way!"
  | isQuestion xs && allUpper xs = "Calm down, I know what I'm doing!"
  | allUpper xs = "Whoa, chill out!"
  | isQuestion xs = "Sure."
  | otherwise = "Whatever."

  where
  isQuestion xs = last (trim' xs) == '?'
  allUpper xs = all isUpper (filter isAlpha xs) && not (isSilence $ filter isAlpha xs)
  isSilence xs = xs == "" || all isSpace xs 
  trim' xs
    | null xs = []
    | otherwise = filter notSpace xs

  notSpace s = not (isSpace s)
