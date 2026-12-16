import Auxiliar
data Orden = InOrden | PreOrden | PostOrden


{- funcion: nVacios
    Descripcion: Devuelve el total de nodos vacios en un arbol
    Uso: nVacios ((AB 4 (vacio) (AB 3 Vacio Vacio))) // usar otro ejemplo

-}

nVacios :: Arbol a -> Int
nVacios Vacio = 1
nVacios (AB r t1 t2) = nVacios t1 + nVacios t2

{- funcion: refleja
    Descripcion: Hace que todos los subarboles izquierdos se vuelvan subarboles derechos y viceversa
    uso: refleja ( AB 4 Vacio ( AB 3 Vacio ( AB 5 Vacio Vacio ) ) )
                 AB 4 ( AB 3 ( AB 5 Vacio Vacio ) Vacio ) Vacio
-}

refleja :: Arbol a -> Arbol a
refleja Vacio = Vacio
refleja (AB r t1 t2) = (AB r) (refleja t2) (refleja t1)


{- funcion: maximo
    Descripicon: Devuelve el elemento maximo de un arbol
    uso:
-}

maximo :: Ord a => Arbol a -> a
maximo (AB r Vacio Vacio) = r
maximo (AB r t1 Vacio) = maxi r (maximo t1)
maximo (AB r Vacio t2) = maxi r (maximo t2)
maximo (AB r t1 t2) = maxi r (maxi (maximo t1) (maximo t2))



{- funcion: recorrido
    Descripcion: Devuelve una lista con los elementos de un árbol de acuerdo
     con alguno de los tres recorridos:
    uso: recorrido ( AB 4 Vacio ( AB 3 Vacio ( AB 5 Vacio Vacio ) ) ) InOrden
                   [4 ,3 ,5]

         recorrido ( AB 4 Vacio ( AB 3 Vacio ( AB 5 Vacio Vacio ) ) ) PostOrden
                   [5 ,3 ,4] 

         recorrido (AB 4 Vacio (AB 3 Vacio (AB 5 Vacio Vacio))) PreOrden    
                    [4,3,5]  
-}

recorrido :: Arbol a -> Orden -> [a]
recorrido Vacio _ = []
recorrido (AB r t1 t2) InOrden = recorrido t1 InOrden ++ [r] ++ recorrido t2 InOrden
recorrido (AB r t1 t2) PostOrden = recorrido t1 PostOrden ++ recorrido t2 PostOrden ++ [r]
recorrido (AB r t1 t2)  PreOrden = [r] ++ recorrido t1 PreOrden ++ recorrido t2 PreOrden

{- funcion: esBalanceado
    Descripcion: Verifica si un árbol está balanceado; si lo está regresa True, de lo contrario False
    Uso: esBalanceado ( AB 1 ( AB 2 Vacio Vacio ) ( AB 3 Vacio Vacio ) )
        True
-}

esBalanceado :: Arbol a -> Bool
esBalanceado Vacio = True
esBalanceado (AB r t1 t2) = if altura t1 - altura t2 > 1 then False
                            else if altura t2 - altura t1 > 1 then False 
                            else if esBalanceado t1 then esBalanceado t2
                            else False



{- funcion: listaArbol
    Descripcion:Recibe una lista de elementos cualesquiera y regresa un árbol
binario de búsqueda, no necesariamente balanceado
    uso: listaArbol [5 ,3 ,7 ,1 ,9]
         AB 5 ( AB 3 ( AB 1 Vacio Vacio ) Vacio ) ( AB 7 Vacio ( AB 9 Vacio Vacio ) )
-}

listaArbol :: Ord a => [ a ] -> Arbol a
listaArbol [] = Vacio
listaArbol (x:xs) = insertLis xs (dentroA x Vacio) 