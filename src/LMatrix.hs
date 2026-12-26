module LMatrix (
    validate, validateSafe,
    validateConstructor, validateConstructorSafe,
    flatten, fromFlat,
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


flatten :: Matrix -> (M,N,FlatMatrix)
flatten = undefined

fromFlat :: M -> N -> FlatMatrix -> Matrix
fromFlat = undefined
