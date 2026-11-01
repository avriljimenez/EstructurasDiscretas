data Nat = Cero | S Nat deriving (Eq, Show)

{-funcion: a_natural 
  Descripcion: esta funcion toma un entero y lo devuelve a su estructura de dato natural
  uso: a_natural 2
       S (S Cero)
-}

a_natural :: Int -> Nat
a_natural 0 = Cero 
a_natural n = S (a_natural (n - 1))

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

{-funcion: potenciaNat
  Descripcion: eleva un numero natural a la potencia del segundo
  uso: potencia (S (S (S Cero)))
       S (S (S (S (S (S (S (S (S Cero))))))))
-}

potenciaNat :: Nat -> Nat
potenciaNat 