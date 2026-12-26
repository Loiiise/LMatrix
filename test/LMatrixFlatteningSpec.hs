module LMatrixFlatteningSpec (spec) where

import Test.Hspec

import LMatrix

spec :: Spec
spec = do
  {- The validation functions are currently implicitly tested. -}
  describe "validateTestData" $ do
    mapM_ validateTestData testMatrixAndMatrixConstructors
  
  describe "createFlatFromMatrix" $ do
    mapM_ createFlatFromMatrix testMatrixAndMatrixConstructors
  
  describe "createMatrixFromFlat" $ do
    mapM_ createMatrixFromFlat testMatrixAndMatrixConstructors

  
  describe "createConstructorFromMatrix" $ do
    mapM_ createConstructorFromMatrix testMatrixAndMatrixConstructors
  
  describe "createMatrixFromConstructor" $ do
    mapM_ createMatrixFromConstructor testMatrixAndMatrixConstructors
  where 
    validateTestData :: (MatrixConstructor, Matrix) -> Spec
    validateTestData (c,matrix) = it ("validate:\n" ++ show c ++ "\nand\n" ++ show matrix) $
      ((validateConstructor c == c) && (validate matrix == matrix)) `shouldBe` True
    

    createFlatFromMatrix :: (MatrixConstructor, Matrix) -> Spec
    createFlatFromMatrix (MatrixConstructor _ _ flat,matrix) = it ("creates:\n" ++ show flat ++ "\nfrom\n" ++ show matrix) $
      flatten matrix `shouldBe` flat

    createMatrixFromFlat :: (MatrixConstructor, Matrix) -> Spec
    createMatrixFromFlat (MatrixConstructor m n flat,matrix) = it ("creates:\n" ++ show matrix ++ "\nfrom\n" ++ show flat) $
      fromFlat m n flat `shouldBe` matrix

    
    createConstructorFromMatrix :: (MatrixConstructor, Matrix) -> Spec
    createConstructorFromMatrix (c,matrix) = it ("creates:\n" ++ show c ++ "\nfrom\n" ++ show matrix) $
      toConstructor matrix `shouldBe` c

    createMatrixFromConstructor :: (MatrixConstructor, Matrix) -> Spec
    createMatrixFromConstructor (c,matrix) = it ("creates:\n" ++ show matrix ++ "\nfrom\n" ++ show c) $
      fromConstructor c `shouldBe` matrix


    {- A set of constructors and matrices where each item in the list represents the one Matrix -}
    testMatrixAndMatrixConstructors :: [(MatrixConstructor, Matrix)]
    testMatrixAndMatrixConstructors = [
      (MatrixConstructor 1 1 [0], [[0]]),
      (MatrixConstructor 2 2 [1,2,3,4], [[1,3],[2,4]]),
      (MatrixConstructor 3 2 [1,2,3,4,5,6], [[1,3,5],[2,4,6]]),
      (MatrixConstructor 2 3 [1,2,3,4,5,6], [[1,4],[2,5],[3,6]]),

      (MatrixConstructor 3 2 [143,27126,372,4123,51234,61], [[143,372,51234],[27126,4123,61]]),
      (MatrixConstructor 2 3 [15476,23,354,42,5678,61], [[15476,42],[23,5678],[354,61]])
      ]
