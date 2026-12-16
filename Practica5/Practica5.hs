import Auxiliar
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
decimal_binario 0 = [0]
decimal_binario 1 = [1]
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
recuperaElemento [] 0 = -1
recuperaElemento (x:xs) n =  if n < 0 then -1  
                            else if n == 0 then x 
                            else recuperaElemento xs (n-1)

{- funcion: rota
    Descripcion: Toma una lista y traslada el primer elemento de una lista xs al final.
Se repite esta acción n veces usando la lista resultante en cada paso
    uso: rota [1,2,3,4] 3
                [4,1,2,3]
-}

rota :: [Int]  -> Int -> [Int]
rota [] 0 = []
rota (x:xs) n = if n == 0 then x:xs 
                else rota (pasa (x:xs)) (n-1)

{- funcion: extranio
    Descripcion: Toma como entrada un entero positivo N. Si N es par, el algoritmo lo divide
sobre dos, y si N es impar, el algoritmo lo multiplica por tres y agrega uno. El
algoritmo repite esto, hasta que N es uno. Su tarea es simular la ejecución
del algoritmo para un valor dado de N
    uso: extranio 12
            [12, 6, 3, 10, 5, 16, 8, 4, 2, 1]
-}

extranio :: Int -> [Int]
extranio 0 = []
extranio 1 = [1]
extranio n = if par n then n : extranio (n `div` 2 ) 
            else n : extranio (n * 3 + 1 )
