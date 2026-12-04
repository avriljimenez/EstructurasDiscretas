module Auxiliar where


{-funcion: reversa
    Descripcion: Toma una lista y regresa la lista en reversa
    uso: reversa [1,2,3,4]
                 [4,3,2,1]
-}

reversa :: [Int] -> [Int]
reversa [] = []
reversa (x:xs) = (reversa xs) ++ [x]