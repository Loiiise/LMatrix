module LMatrix (
    validate, validateSafe,
    validateConstructor, validateConstructorSafe,
    flatten, fromFlat,
    toConstructor, fromConstructor,
    module LMultiplication, 
    module LTypes
    ) where

import LMultiplication
import LTypes

import Data.Maybe (fromJust)


-- | Checks validity of a Matrix.
-- A Matrix is considered valid if all its Vectors are the same size.
-- Returns validated Matrix if succesfull, throws error otherwise.
validate :: Matrix -> Matrix
validate = fromJust . validateSafe

-- | Checks validity of a Matrix.
-- A Matrix is considered valid if all its Vectors are the same size.
-- Returns validated Matrix if succesfull, Nothing otherwise.
validateSafe :: Matrix -> Maybe Matrix
validateSafe matrix | isValid matrix = Just matrix
                    | otherwise      = Nothing
  where
    isValid :: Matrix -> Bool
    isValid [] = True
    isValid (firstVector:otherVectors) = vectorsHaveLength (length firstVector) otherVectors
      where
        vectorsHaveLength :: Int -> Matrix -> Bool
        vectorsHaveLength _ []     = True
        vectorsHaveLength m (v:vs) = length v == m && vectorsHaveLength m vs

-- | Checks validity of a MatrixConstructor.
-- A MatrixConstructor is considered valid if its FlatMatrix has m*n elements.
-- Returns validated MatrixConstructor if succesfull, throws error otherwise.
validateConstructor :: MatrixConstructor -> MatrixConstructor
validateConstructor = fromJust . validateConstructorSafe

-- | Checks validity of a MatrixConstructor.
-- A MatrixConstructor is considered valid if its FlatMatrix has m*n elements.
-- Returns validated MatrixConstructor if succesfull, Nothing otherwise.
validateConstructorSafe :: MatrixConstructor -> Maybe MatrixConstructor
validateConstructorSafe c@(MatrixConstructor m n xs) | m * n == length xs = Just c
                                                     | otherwise          = Nothing

-- | Flattens the Matrix.
-- Note that a FlatMatrix is a concatination of rows, whereas a Matrix is a collection of columns.
flatten :: Matrix -> FlatMatrix
flatten = undefined

-- | Creates an m*n Matrix from its flat version.
-- Note that a FlatMatrix is a concatination of rows, whereas a Matrix is a collection of columns.
fromFlat :: M -> N -> FlatMatrix -> Matrix
fromFlat = undefined

-- | Creates a MatrixConstructor of a Matrix.
-- Note that a FlatMatrix is a concatination of rows, whereas a Matrix is a collection of columns.
toConstructor :: Matrix -> MatrixConstructor
toConstructor = undefined

-- | Creates an m*n Matrix from a MatrixConstructor.
-- Note that a FlatMatrix is a concatination of rows, whereas a Matrix is a collection of columns.
fromConstructor :: MatrixConstructor -> Matrix
fromConstructor = undefined