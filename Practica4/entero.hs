import Auxiliar

data Ent = Zero | Succ Ent | Neg Ent deriving (Eq, Show)

{-funcion: a_entero
  Descripcion: Entra un numero natural y lo regresa en su valor entero
  uso:a_entero Cero
      0

      a_entero (S (S (S Cero)))
      3
-}

a_entero :: Nat -> Int
a_entero Cero = 0
a_entero (S n) = 1 + a_entero n

{-funcion: multiEnt
  Descripcion: toma dos enteros y regresa el producto de ellos
  uso: multiEnt ( Neg ( Succ ( Succ ( Succ ( Succ Zero ) ) ) ) ) ( Succ ( Succ Zero ) )
        Neg ( Succ ( Succ ( Succ ( Succ ( Succ ( Succ ( Succ ( Succ Zero ) ) ) ) ) ) ) )
-}

multiEnt :: Ent -> Ent -> Ent
multiEnt (n Zero)= Zero
multiEnt (n succ Zero) = n