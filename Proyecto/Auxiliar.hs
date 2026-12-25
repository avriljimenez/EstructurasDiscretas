module Auxiliar where
import LineasMetrobus
data Arbol a = Vacio | AB a (Arbol a) (Arbol a) deriving (Eq, Ord, Show)

    {- funcion: estaEn
        descripcion: verifica si la estacion que recibe se encuentra dentro de la linea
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
listaArbol (x:xs) = AB x  Vacio (listaArbol xs)

{- funcion: estaenAB
    descripcion: recorre un arbol y devuelve True si la estacion indicada existe en el o False en caso contrario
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
    descripcion: busca una estacion las lineas que estan asociadas a su numero y devuelve el numero de la linea donde se encuentra (o 0 si no esta)
    uso: buscaEs "Tacubaya" [(2,linea2), (3,linea3), (7,linea7)]
         2
-}

buscaEs :: String -> [(Int, [String])] -> Int
buscaEs _ [] = 0
buscaEs e ((n, ys):resto)= if estaEn e ys
                        then n
                        else buscaEs e resto

{- funcion: inserta
    descripcion: agrega una estacion al final de una lista de estaciones
    uso: inserta "Chapultepec" ["Reforma", "Insurgentes", "Sevilla"]
        ["Reforma","Insurgentes","Sevilla","Chapultepec"]

-}

inserta :: String -> [String] -> [String]
inserta e [] = [e]
inserta e (x:xs) = x : inserta e xs

{- funcion: contar
    descripcion: cuenta y devuelve el numero de elementos que tiene una lista
    uso: contar ["La Raza", "Buenavista", "Hidalgo"]
        3
-}

contar :: [a] -> Int
contar [] = 0
contar (x:xs) = 1 + contar xs

{- funcion: tomarE
    descripcion: toma los primeros n elementos de una lista y devueve una lista con ellos
    uso: tomarE 2 ["Ghandi", "Antropología", "Auditorio", "Campo Marte"]
        ["Ghandi","Antropolog\237a"]
-}

tomarE :: Int -> [String] -> [String]
tomarE 0 _ = []
tomarE _ [] = []
tomarE n (x:xs) = x : tomarE (n - 1) xs

{- funcion:quitarE
    descripcion: elimina los primeros n elementos y devuelve el resto
    uso: quitarE 2 ["Tepalcates", "Nicolás Bravo", "Canal de San Juan", "CCH Oriente"]
        ["Canal de San Juan","CCH Oriente"]

-}

quitarE :: Int -> [String] -> [String]
quitarE 0 xs = xs
quitarE _ [] = []
quitarE n (_:xs) = quitarE (n - 1) xs

{- funcion: elementoEn
    descripcion: devuelve la estacion que se encuentra en el lugar indicado, tomando encuenta que se empieza a contar desde 0
    uso: elementoEn 2 ["Tenayuca", "Progreso Nacional", "Montevideo", "Coltongo"]
        "Montevideo"
-}

elementoEn :: Int -> [String] -> String
elementoEn 0 (x:_) = x
elementoEn n (_:xs) = elementoEn (n - 1) xs

{- funcion: construirAB
    descripcion: recibe una lista de estaciones y regresa un arbol balanceado
    uso: construirAB ["Tlatelolco", "Guerrero", "Buenavista"]
        AB "Guerrero" (AB "Tlatelolco" Vacio Vacio) (AB "Buenavista" Vacio Vacio)
-}

construirAB :: [String] -> Arbol String
construirAB [] = Vacio
construirAB xs = AB (elementoEn (div (contar xs) 2) xs) (construirAB (tomarE (div (contar xs) 2) xs)) (construirAB (quitarE (div (contar xs) 2 + 1) xs))