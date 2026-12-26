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

-- | Checks validity of a Matrix.
-- A Matrix is considered valid if all its Vectors are the same size.
-- Returns validated Matrix if succesfull, throws error otherwise.
validate :: Matrix -> Matrix
validate = undefined

-- | Checks validity of a Matrix.
-- A Matrix is considered valid if all its Vectors are the same size.
-- Returns validated Matrix if succesfull, Nothing otherwise.
validateSafe :: Matrix -> Maybe Matrix
validateSafe = undefined

-- | Checks validity of a MatrixConstructor.
-- A MatrixConstructor is considered valid if its FlatMatrix has m*n elements.
-- Returns validated MatrixConstructor if succesfull, throws error otherwise.
validateConstructor :: MatrixConstructor -> MatrixConstructor
validateConstructor = undefined

-- | Checks validity of a MatrixConstructor.
-- A MatrixConstructor is considered valid if its FlatMatrix has m*n elements.
-- Returns validated MatrixConstructor if succesfull, Nothing otherwise.
validateConstructorSafe :: MatrixConstructor -> Maybe MatrixConstructor
validateConstructorSafe = undefined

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

instance Show MatrixConstructor where
    show = undefined