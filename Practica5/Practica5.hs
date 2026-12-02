import Data.Char (toUpper)

{- funcion: hollerBack
    Descripcion: toma una cadena en minusculas y la devuelve en mayusculas
    uso: hollerBack "hola"
                    HOLA
-}

hollerBack :: String -> String
hollerBack [] = []
hollerBack (x:xs) = toUpper x : hollerBack xs

{- funcion: decimalBinario
    Descripcion: toma un entero en decimal y regresa una lista de enteros en notación binaria
    Uso:decimal_binario 10
     [1 , 0 , 1 , 0]
-}

decimal_binario :: Int -> 