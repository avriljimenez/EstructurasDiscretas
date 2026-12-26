import LineasMetrobus
import Auxiliar



{- funcion: estacionesLinea
    descripcion: cuenta cuantas estaciones tiene una sola linea
    uso: estacionesLinea linea1
        46

-}

estacionesLinea :: [String] -> Int
estacionesLinea [] = 0
estacionesLinea (_:xs) = 1 + estacionesLinea xs

{- funcion: totalEstaciones
    descripcion: Cuenta el total de estaciones de las 4 lineas
    uso: totalEstaciones [linea1, linea2, linea3, linea7]
        151
-}

totalEstaciones :: [[String]] -> Int
totalEstaciones []  = 0
totalEstaciones (x:xs)= estacionesLinea x + totalEstaciones xs

{- funcion: transbordos 
    descripcion: Toma dos lineas y devuelve una lista unicamente con las estaciones de transbordo entre ambas
    uso: transbordos linea1 linea3
        ["Circuito","Buenavista"]
 -}

transbordos :: [String] -> [String] -> [String]
transbordos [] _  = []
transbordos  _ [] = []
transbordos (x:xs) n = if estaEn x n
                        then x : transbordos xs n 
                        else transbordos xs n

{-funcion: existeEstacion
    descripcion: Devuelve True si la estación esta en una linea o False de lo contrario
Si devuelve False pero la estacion se encuentra en cualquiera de las otras lineas debe devolver tambien en que linea se encuentra.
    uso: existeEstacion "Tepalcates" linea1 [(2, linea2), (7, linea7)
        (False,2)
-}

existeEstacion :: String -> [String]-> [(Int, [String])] -> (Bool, Int)
existeEstacion e l1 ln = if estaEn e l1
                            then (True, 1)
                            else (False, buscaEs e ln)

{- funcion: agregaEstacion
    descripcion: agrega una estacion al final de la linea 1
    uso: agregaEstacion "Rectoram"
        ["Indios Verdes","Deportivo 18 de Marzo","Euzkaro","Potrero","La Raza","Circuito","San Simon","Manuel Gonzalez","Buenavista","El Chopo","Revolucion",
        "Plaza de la Republica","Reforma","Hamburgo","Insurgentes","Durango","Alvaro Obregon","Sonora","Campeche","Chilpancingo","Nuevo Leon","La Piedad",
        "Poliforum","Napoles","Colonia del Valle","Ciudad de los Deportes","Parque Hundido","Felix Cuevas","Rio Churubusco","Teatro de los Insurgentes",
        "Jose Maria Velasco","Francia","Olivo","Altavista","La Bombilla","Doctor Galvez","Ciudad Universitaria","Centro Cultural Universitario","Perisur",
        "Villa Olimpica","Corregidora","Ayuntamiento","Fuentes Brotantes","Santa Ursula","La Joya","El Caminero","Rectoram"]
-}

agregaEstacion :: String -> [String]
agregaEstacion e = inserta e linea1

{- funcion: trayecto
    descripcion: Desvuelve una lista de estaciones que existen entre una estacion A y estacion B de una misma linea
    uso: trayecto linea7 "Necaxa" "Hidalgo"
        ["Necaxa","Excelsior","Robles Dominguez","Clave","Misterios","Mercado Beethoven","Peralvillo","Tres Culturas","Glorieta Violeta","Hidalgo"]
-}

trayecto :: [String] -> String -> String -> [String]
trayecto [] _ _ = []
trayecto n a b = guardaEstacion (despuesEstacion n a) b

{- funcion: arbolTrayecto
    descripcion: Dada una estacion de origen y una de destino, devuelve un arbol del trayecto entre el origen y el destino
    uso: arbolTrayecto "Reforma" "Durango" linea1
            AB "Insurgentes" (AB "Hamburgo" (AB "Reforma" Vacio Vacio) Vacio) (AB "Durango" Vacio Vacio)
-}

arbolTrayecto :: String -> String -> [String] -> Arbol String
arbolTrayecto origen destino linea = construirAB (guardaEstacion (despuesEstacion linea origen) destino)

{- funcion: estacionesTerminales
    descripcion: Dado un arbol de trayecto, devuelve una lista con las estaciones ubicadas en los nodos hoja
    uso:estacionesTerminales (arbolTrayecto "Necaxa" "Hidalgo" linea7)
       ["Hidalgo"]
-}

estacionesTerminales :: Arbol String -> [String]
estacionesTerminales Vacio = []
estacionesTerminales (AB x Vacio Vacio) = [x]
estacionesTerminales (AB _ izquierda derecha) = estacionesTerminales izquierda ++ estacionesTerminales derecha

{- funcion: estacionesComun
    descripcion: recibe 2 arboles distintos y devuelve una lista con las estaciones en comun, aquellas que aparecen en ambos arboles
    uso: estacionesComun (AB "Insurgentes" (AB "Coyoacan" Vacio Vacio) (AB "Balderas" Vacio Vacio)) (AB "Balderas" (AB "Insurgentes" Vacio Vacio) (AB "Reforma" Vacio Vacio))
        ["Insurgentes","Balderas"]
-}

estacionesComun :: Arbol String -> Arbol String -> [String]
estacionesComun Vacio _ = []
estacionesComun _ Vacio = []
estacionesComun (AB x izquierda derecha) n = if estaenAB x n
                                            then x : (estacionesComun izquierda n ++ estacionesComun derecha n)
                                            else estacionesComun izquierda n ++ estacionesComun derecha n
                

{- funcion: perteneceTrayecto
    descripcion: Dado el nombre de una estacion y un arbol de trayecto, debuelve True si la estacion forma parte de dicho trayecto o False en caso contrario
    uso: perteneceTrayecto "Indios Verdes" (AB "Indios Verdes" (AB "La Raza" Vacio Vacio) (AB "Buenavista" Vacio Vacio))
        True
-}

perteneceTrayecto :: String -> Arbol String -> Bool
perteneceTrayecto _ Vacio = False
perteneceTrayecto n (AB x izquierda derecha) = if n == x
                                                then True
                                                else if perteneceTrayecto n izquierda
                                                    then True
                                                    else perteneceTrayecto n derecha
 