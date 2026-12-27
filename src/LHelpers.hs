-- | Little helper functions for convenience
module LHelpers (
    mFromMatrix, nFromMatrix,
    columnsFromMatrix, rowsFromMatrix
    ) where

import Data.List (transpose)

import LTypes

mFromMatrix :: Matrix -> M
mFromMatrix (v:_) = length v
mFromMatrix _     = 0

nFromMatrix :: Matrix -> N
nFromMatrix = length

columnsFromMatrix :: Matrix -> Matrix
columnsFromMatrix = id

rowsFromMatrix :: Matrix -> [Vector]
rowsFromMatrix = transpose