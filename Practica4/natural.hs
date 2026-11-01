import Auxiliar

{-funcion: a_natural 
  Descripcion: esta funcion toma un entero y lo devuelve a su estructura de dato natural
  uso: a_natural 2
       S (S Cero)
-}

a_natural :: Int -> Nat
a_natural 0 = Cero 
a_natural n = S (a_natural (n - 1))

{-funcion: potenciaNat
  Descripcion: eleva un numero natural a la potencia del segundo
  uso: potencia (S (S (S Cero)))
       S (S (S (S (S (S (S (S (S Cero))))))))
-}

potenciaNat :: Nat -> Nat -> Nat
potenciaNat n Cero = S Cero
potenciaNat n (S m) = multiplica_nat n (potenciaNat n m)

{- funcion: facNat
   Descripcion: devuelve el factorial de un numero dado
   Uso:facNat ( S ( S ( S Cero ) ) )
        S ( S ( S ( S ( S ( S Cero ) ) ) ) )
-}

facNat :: Nat -> Nat 
facNat Cero = S Cero
facNat (S m) = multiplica_nat (S m) (facNat m)

