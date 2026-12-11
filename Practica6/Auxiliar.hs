module Auxiliar where
data Arbol a = Vacio | AB a (Arbol a) (Arbol a) deriving (Eq, Ord, Show)

{- funcion: maxi
    Descripcion: Regresa en valor maximo de 2 numeros float
    uso:
-}

maxi :: Ord a => a -> a ->a
maxi x n = if x > n then x else n

{- funcion: altura
    Descripcion: 
    uso:
-}

altura :: Arbol a -> Int
altura Vacio = 0
altura (AB r t1 t2) = 1 + maxi (altura t1) (altura t2)

{- funcion: dentroA
    Descripcion:
    uso:
-}

dentroA :: Ord a => a -> Arbol a -> Arbol a
dentroA n Vacio = AB n Vacio Vacio
dentroA n (AB r t1 t2) = if n < r then AB r (dentroA n t1) t2 
                            else if n > r then AB r t1 (dentroA n t2)
                            else (AB r t1 t2 )

{- funcion: auxlis
    Descripcion:
    uso:
-}

auxlis :: Ord a => [a] -> Arbol a -> Arbol a
auxlis [] arbol = arbol
auxlis (x:xs) arbol = auxlis xs (dentroA x arbol)