import Auxiliar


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
multiEnt n Zero = Zero
multiEnt Zero m = Zero

multiEnt n (Succ m) = suma_ent n (multiEnt n m)
multiEnt n (Neg m) = invierteEnt (multiEnt n (Succ m))


