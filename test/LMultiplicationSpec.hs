module LMultiplicationSpec (spec) where

import Test.Hspec
import Control.Exception (evaluate)

import LMatrix

spec :: Spec
spec = do
  describe "multiplyScalarWithVector" $ do
    mapM_ test testScalarVectorCombinations
    
  describe "multiplyVectorWithScalar" $ do
    mapM_ (\(s,v,e) -> test (v,s,e)) testScalarVectorCombinations
  
  describe "multiplyScalarWithMatrix" $ do
    mapM_ test testScalarMatrixCombinations
    
  describe "multiplyMatrixWithScalar" $ do
    mapM_ (\(s,m,e) -> test (m,s,e)) testScalarMatrixCombinations

  describe "multiplyMatrixWithMatrix" $ do
    mapM_ test testMatrixMatrixCombinations

  describe "failMultiplyingMatrixWithIncompatibleMatrix" $ do 
    it "throws for matrices with incompatible dimensions" $
      mapM_ (\(m1,m2) -> evaluate (m1 *^ m2) `shouldThrow` anyException) testInvalidMatrixMatrixCombinations

  where 
    test ::(LMultiply a b e, Show a, Show b, Show e, Eq e) => (a,b,e) -> Spec
    test (a, b, expected) = it ("computes " ++ show a ++ " *^ " ++ show b) $
      a *^ b `shouldBe` expected
  
    testScalarVectorCombinations :: [(Scalar,Vector,Vector)]
    testScalarVectorCombinations = [
      (2, [1,2], [2,4]),
      (4, [6,3], [24,12])
      ]

    testScalarMatrixCombinations :: [(Scalar,Matrix,Matrix)]
    testScalarMatrixCombinations = [
      (2, [[1,2],[3,4]], [[2,4],[6,8]]),
      (4, [[6,3,5],[7,3,9],[1,6,3],[9,3,5]], [[24,12,20],[28,12,36],[4,24,12],[36,12,20]])
      ]
    
    -- Specifies Matrices that can be multiplied along with the expected result.
    testMatrixMatrixCombinations :: [(Matrix,Matrix,Matrix)]
    testMatrixMatrixCombinations = map fromFlat3 [
      ((2,2, [   1,   2,
                 3,   4 ]),
       (2,2, [   5,   6,
                 7,   8 ]),
       (2,2, [  19,  22,
                43,  50 ])),

      ((3,2, [   7,  14, 
                 3,  19, 
                12,   5           ]),
       (2,4, [   8,   2,  17,  11, 
                 6,  20,   4,   9 ]),
       (3,4, [ 140, 294, 175, 203, 
               138, 386, 127, 204, 
               126, 124, 224, 177 ]))
      ]

    -- Matrices that can't be multiplied. Expect them all to error.
    testInvalidMatrixMatrixCombinations :: [(Matrix,Matrix)]
    testInvalidMatrixMatrixCombinations = [
       -- A 2*1 matrix can't be multiplied by another 2*1 matrix.
       ([[1,0]], [[9,8]])
      ]

fromFlat3 :: ((M,N,FlatMatrix),(M,N,FlatMatrix),(M,N,FlatMatrix)) -> (Matrix,Matrix,Matrix)
fromFlat3 = map3 (uncurry3 $ fromFlat)

map3 :: (a -> b) -> (a,a,a) -> (b,b,b)
map3 f (x, y, z) = (f x, f y, f z)

uncurry3 :: (a -> b -> c -> d) -> (a, b, c) -> d
uncurry3 f (a, b, c) = f a b c