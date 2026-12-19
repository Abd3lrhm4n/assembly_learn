module DNA (toRNA) where

toRNA :: String -> Either Char String
toRNA = traverse replacer

replacer :: Char -> Either Char Char
replacer 'G' = Right 'C'
replacer 'C' = Right 'G'
replacer 'T' = Right 'A'
replacer 'A' = Right 'U'
replacer c = Left c