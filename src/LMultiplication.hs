{-# LANGUAGE FunctionalDependencies #-}
{-# LANGUAGE FlexibleInstances #-}

-- | Custom multiplication for LMatrix types
-- The default Haskell `*` operator has type `a -> a -> a`.
-- This works fine for matrix multiplication, but I wanted a singular operator that can be used to
-- mulitply matrices with eachother, aswell as a scalar with a vector or a matrix, or a vector 
-- and a matrix with each other.

module LMultiplication (LMultiply (..)) where

import LTypes
import LHelpers

infixr 7 *^

class LMultiply a b c | a b -> c where
  (*^) :: a -> b -> c

instance LMultiply Scalar Vector Vector where
  s *^ v = map (s *) v
  
instance LMultiply Vector Scalar Vector where
  v *^ s = s *^ v

instance LMultiply Scalar Matrix Matrix where
  s *^ m = map (s *^) m

instance LMultiply Matrix Scalar Matrix where
  m *^ s = s *^ m

instance LMultiply Matrix Matrix Matrix where
  m1 *^ m2 | nFromMatrix m1 == mFromMatrix m2 = [ [ sum (zipWith (*) row col) | row <- (rowsFromMatrix m1) ] | col <- m2 ]
           | otherwise                        = error $ "Incompatible dimensions for multiplication:\n" ++ show m1 ++ "\nand\n" ++ show m2