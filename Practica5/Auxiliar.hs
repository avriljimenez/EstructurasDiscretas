module Auxiliar where

{- funcion: pasa
    Descripcion: Toma la cabeza de la lista y la pasa a la cola
    uso: pasa [1,2,3,4] 
              [2,3,4,1]
-}

pasa :: [Int] -> [Int]
pasa [] = []
pasa (x:xs) = xs ++ [x]

{- funcion: par
    Descripcion: Dado un numero entero regresa si es verdadero o falso
    uso: par 5
            False
-}

par :: Int -> Bool
par x = if x `mod` 2 == 0 then True else False

       