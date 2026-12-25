module Auxiliar where
import LineasMetrobus
data Arbol a = Vacio | AB a (Arbol a) (Arbol a) deriving (Eq, Ord, Show)

    {- funcion: estaEn
        descripcion: tona
        uso: estaEn "Insurgentes" linea1
            True
    -}

estaEn :: String -> [String] -> Bool
estaEn _ []  = False
estaEn e (y:ys) = if e == y
                  then True
                  else estaEn e ys

{- funcion: despuesEstacion
    descripcion: recorre una linea y devuelve la lista de estaciones que estan despues de esa estacion
    uso: despuesEstacion linea7 "Ghandi"
        ["Ghandi","Antropolog\237a","Auditorio","Campo Marte"]
-}

despuesEstacion :: [String] -> String -> [String]
despuesEstacion [] _ = []
despuesEstacion (x:xs) n = if x == n
                            then x:xs
                            else despuesEstacion xs n

{-funcion: guardaEstacion
    descripcion: recorre una linea y devuelve una lista de las estaciones que estan antes y la estacion indicada
    uso: guardaEstacion linea2 "CCH Oriente"
        ["Tepalcates","Nicol\225s Bravo","Canal de San Juan","General Antonio de Le\243n","Constituci\243n de Apatzing\225n","CCH Oriente"]

-}

guardaEstacion :: [String] -> String -> [String]
guardaEstacion [] _ = []
guardaEstacion (x:xs) n = if x == n
                        then [x]
                        else x : guardaEstacion xs n

{- funcion: listaArbol
    descripcion: toma una lista de estaciones y la convierte en un arbol binario
    uso: listaArbol ["Necaxa", "Hidalgo", "Reforma"]
        AB "Necaxa" Vacio (AB "Hidalgo" Vacio (AB "Reforma" Vacio Vacio))
-}

listaArbol :: [String] -> Arbol String
listaArbol []  = Vacio
listaArbol xs = AB x  Vacio (listaArbol xs)

{- funcion: estaenAB
    descripcion:
    uso: estaenAB "Hidalgo" (AB "Necaxa" Vacio (AB "Hidalgo" Vacio Vacio))
        True
-}

estaenAB :: String -> Arbol String -> Bool
estaenAB _ Vacio = False
estaenAB n (AB x izq der) = if n == x
                            then True
                            else if estaenAB n izq
                            then True
                            else estaenAB n der

{- funcion: buscaEs
    descripcion:
    uso: busca "Tacubaya" [(2,linea2), (3,linea3), (7,linea7)]
         2
-}

buscaEs :: String -> [(Int, [String])] -> Int
buscaEs _ [] = 0
buscaEs e ((n, ys):resto)= if estaEn e ys
                        then n
                        else buscaEs e resto

{- funcion: inserta
    descripcion:
    uso: inserta "Chapultepec" ["Reforma", "Insurgentes", "Sevilla"]
        ["Reforma","Insurgentes","Sevilla","Chapultepec"]

-}

inserta :: String -> [String] -> [String]
inserta e [] = [e]
inserta e (x:xs) = x : inserta e xs

{- funcion: contar
    descripcion: 
    uso:
-}

contar :: [a] -> Int
contar [] = 0
contar (x:xs) = 1 + contar xs