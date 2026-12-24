module DNA (nucleotideCounts, Nucleotide(..)) where

import Data.Map (Map, fromList, insertWith)
import qualified Data.Map as Map
import Data.Either (partitionEithers)

-- Define the Nucleotide type with deriving clauses for Eq, Ord, and Show
data Nucleotide = A | C | G | T deriving (Eq, Ord, Show)

-- Function to count nucleotides in a DNA strand
nucleotideCounts :: String -> Either String (Map Nucleotide Int)
nucleotideCounts xs =
    case partitionEithers (map charToNucleotide xs) of
        ([], nucleotides) -> Right (foldr countNucleotide emptyCounts nucleotides)
        (errs, _)         -> Left ("Invalid nucleotide(s): " ++ show errs)

-- Convert a character to a Nucleotide or return an error message
charToNucleotide :: Char -> Either Char Nucleotide
charToNucleotide 'A' = Right A
charToNucleotide 'C' = Right C
charToNucleotide 'G' = Right G
charToNucleotide 'T' = Right T
charToNucleotide c   = Left c  -- Invalid character

-- Initialize the map with all nucleotides set to 0
emptyCounts :: Map Nucleotide Int
emptyCounts = fromList [(A, 0), (C, 0), (G, 0), (T, 0)]

-- Update the count of a nucleotide in the map
countNucleotide :: Nucleotide -> Map Nucleotide Int -> Map Nucleotide Int
countNucleotide n = insertWith (+) n 1
