data Arbol a = Vacio | AB a (Arbol a) (Arbol a) deriving (Eq, Ord, Show)

{- funcion: nVacios
    Descripicon: Devuelve el total de nodos vacios en un arbol
    Uso: nVacios ((AB 4 (vacio) (AB 3 Vacio Vacio))) // usar otro ejemplo

-}

nVacios :: Arbol a -> Int
nVacios Vacio = 1
nVacios (AB r t1 t2) = nVacios t1 + nVacios t2

{- funcion: refleja
    Descripicon: Hace que todos los subarboles izquierdos se vuelvan subarboles derechos y viceversa
    uso: 
-}

refleja :: Arbol a -> Arbol a
refleja Vacio = Vacio
refleja (AB r t1 t2) = (AB r) (refleja t2) (refleja t1)


{- funcion: maximo
    Descripicon: Devuelve el elemento maximo de un arbol
    uso:
-}



