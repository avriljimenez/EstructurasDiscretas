module Auxiliar where
data Arbol a = Vacio | AB a (Arbol a) (Arbol a) deriving (Eq, Ord, Show)

{- funcion: maxi
    Descripcion: Regresa el valor maximo de 2 numeros 
    uso: maxi 10.9 5.4
         10.9
-}       

maxi :: Ord a => a -> a ->a
maxi x n = if x > n then x else n

{- funcion: altura
    Descripcion: calcula la altura de un arbol binario
    uso: altura (AB 5 (AB 3 Vacio Vacio) Vacio)
                    2
-}

altura :: Arbol a -> Int
altura Vacio = 0
altura (AB r t1 t2) = 1 + maxi (altura t1) (altura t2)

{- funcion: dentroA
    Descripcion: Inserta un elemento en un arbol binario, no lo duplica si ya existe
    uso: dentroA 4 (AB 5 (AB 3 Vacio Vacio) Vacio)
                    AB 5 (AB 3 Vacio (AB 4 Vacio Vacio)) Vacio
-}

dentroA :: Ord a => a -> Arbol a -> Arbol a
dentroA n Vacio = AB n Vacio Vacio
dentroA n (AB r t1 t2) = if n < r then AB r (dentroA n t1) t2 
                            else if n > r then AB r t1 (dentroA n t2)
                            else (AB r t1 t2 )

{- funcion: insertLis
    Descripcion: Inserta todos los elementos de una lista dentro de un arbol binario
    uso: insertLis [5, 3, 7] Vacio
                    AB 5 (AB 3 Vacio Vacio) (AB 7 Vacio Vacio)
-}

insertLis :: Ord a => [a] -> Arbol a -> Arbol a
insertLis [] arbol = arbol
insertLis (x:xs) arbol = insertLis xs (dentroA x arbol)