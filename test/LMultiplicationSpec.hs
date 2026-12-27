module LMultiplicationSpec (spec) where

import Test.Hspec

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
