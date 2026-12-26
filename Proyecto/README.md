# Proyecto: Metrobús me lleva a casa
## Objetivo:
usar la recursion tanto en listas como en arboles para crear funciones para que el buscar lineas, estaciones, transbordos del metrobus sea mas facil para el usuario
## Funcionamiento:
Este proyecto esta organizado en 3 archivos .hs, cada uno con una responsabilidad diferente
* **`LineasMetrobus.hs`**: aqui se encuentran la linea 1, 2,3 y 7 del metrobus representadas en "Listas"
* ** `Proyecto.hs`**: aqui encontramos las funciones principales de el proyecto, en total son 10
1. estacionesLinea
2. totasEstaciones
3. transbordos
4. existeEstacion
5. agregaEstacion
6. trayecto
7. arbolTrayecto
8. estacionesTerminales
9. estacionesComun
10. perteneceTrayecto

* **`Auxiliar.hs`**: aqui se encuentran todas las funciones auxiliares que usan algunas de las funciones principales, en total aqui tenemos 12 funciones auxiliares:
1. estaEn
2. despuesEstacion
3. guardaEstacion
4. listaArbol
5. estaenAB
6. buscaEs
7. inserta
8. conatar
9. tomarE
10. quitarE
11. ElementoEn
12. construirAB

## Ejecucion
1. Clona este repositorio :
git clone [https://github.com/avriljimenez/EstructurasDiscretas.git]

2. Entra a la carpeta del proyecto:
* cd Proyecto
3. Abre desde la terminal el interprete colocando:
* ghci
4. carga el archivo principal con:
* :l Proyecto
5. prueba las diferentes funciones ejemplo:
* estacionesLinea linea1

= 46

## Tiempo requerido
aproximadamente 4 dias 

## Comentarios extra
En la funcion agregaEstacion , la linea que yo elegi fue la linea 1 ya que no viajo siempre en esa linea pero si es la que mas he ocupado, la estacion que agrege fue la de "Rectoram" si bien creo que no deberia ir hasta el final pero como el ejercicio lo pedia asi lo puse, creo que yo la pondria entre dr galvez y Ciudad Universitaria ya que es de los tramos mas largos que tiene esa linea, tambien por que por ahi pasas enfrente de rectoria por eso en nombre de "Rectoram"

