
import Data.Char (toUpper)

{- funcion: hollerBack
    Descripcion: toma una cadena en minusculas y la devuelve en mayusculas
    uso: hollerBack "hola"
                    HOLA
-}

hollerBack :: String -> String
hollerBack [] = []
hollerBack (x:xs) = toUpper x : hollerBack xs

{- funcion: decimal_binario
    Descripcion: toma un entero en decimal y regresa una lista de enteros en notación binaria
    Uso:decimal_binario 10
        [1 , 0 , 1 , 0]
-}

decimal_binario :: Int -> [Int]
decimal_binario 0 = []
decimal_binario x = decimal_binario (x `div` 2) ++ [x `mod` 2]

{- funcion: replica
    Descripcion: toma un entero x y un entero n, y devuelve una lista que consta de n apariciones de x
    uso: replica 1 3
        [1,1,1]
-}

replica :: Int -> Int -> [Int]
replica x 0 = []
replica x n = x : replica x (n - 1)

{- funcion: recuperaElemento
    Descripcion: Toma una lista y devuelve el elemento del indice especificado en la lista
    uso: recuperaElemento [1, 2, 3, 4] 2
                            3
-}

recuperaElemento :: [Int] -> Int -> Int
recuperaElemento [] 0 = 0
recuperaElemento (x:xs) n =  if n == 0 then x else recuperaElemento xs (n-1)
