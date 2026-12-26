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


validate :: Matrix -> Matrix
validate = undefined

validateSafe :: Matrix -> Maybe Matrix
validateSafe = undefined


validateConstructor :: MatrixConstructor -> MatrixConstructor
validateConstructor = undefined

validateConstructorSafe :: MatrixConstructor -> Maybe MatrixConstructor
validateConstructorSafe = undefined


flatten :: Matrix -> FlatMatrix
flatten = undefined

fromFlat :: M -> N -> FlatMatrix -> Matrix
fromFlat = undefined

toConstructor :: Matrix -> MatrixConstructor
toConstructor = undefined

fromConstructor :: MatrixConstructor -> Matrix
fromConstructor = undefined

instance Show MatrixConstructor where
    show = undefined