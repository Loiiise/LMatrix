module LTypes (
    Scalar,
    VectorElement,Vector, 
    Matrix,
    FlatMatrix,
    M,N,
    MatrixConstructor (..)
    ) where

-- | Scalar is an integer now, but could later be extended to other numeric types
type Scalar = Int

-- | VectorElement is a Scalar now, but could be a Vector or even a Matrix later
type VectorElement = Scalar

-- | The most trivial type
type Vector = [VectorElement]

-- | A Matrix is a list of Vectors. Note that that should be interpreted as a list of columns, not rows.
type Matrix = [Vector]

-- | A FlatMatrix is all rows of a matrix concatinated. Note that this is not the same as concatinating all Vectors, since every Vector is a column.
type FlatMatrix = [VectorElement]

-- | Types used to show the dimensions of an m by n matrix.
-- m is the length of each Vector, the amount of rows in a Matrix.
type M = Int
-- n is the amount of Vectors, the amount of columns in a Matrix.
type N = Int

-- | A MatrixConstructor is a convenient data structure that holds all information needed to construct a Matrix
data MatrixConstructor = MatrixConstructor { mFromConstructor :: M, nFromConstructor :: N, flatMatrixFromConstructor :: FlatMatrix}
  deriving (Show,Eq)