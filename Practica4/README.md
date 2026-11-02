## La chivita recursiva
La recursion es un proceso en donde para poder obtener algun resultado se realiza un proceso que se va llamando a el mismo varias veces hasta que llega un momento en el que se llega a un punto en donde el proceso ya no sigue ya que ya se llego al resultado y ahi es cuando se regresa un resultado que se queria obtener

# 1. ¿Cuál es la diferencia de las operaciones implementadas en ambos archivos? ¿Como se manejan todos casos en cada implementación?
en el archivo de enteros.hs se hace uso de los condicionales para poder hacer el caso recursivo, el if, then y else y tambien hace uso de == para comparar, y en el archivo de entero.hs no utiliza ningun condicional si no que ocupa otras funciones auxiliares 

# 2. ¿Por qué se tiene implementada la operación mayorEnt en el archivo enteros.hs ?

porque por ejemplo en restaEnt necesita comparar cual de los 2 valores ed mas grande para ver con cual se queda el signo.

# 3. Si pudieras quedarte con una sola implementación. ¿Cuál sería? Justifica tu respuesta.

yo me quedaria con la implementacion de el archivo entero.hs ya que creo que es menos confuso y asi tienes mejor orden ya que tu funcion auxiliar la puedes tener en otro archivo y solo la importas mediente un modulo o bien la podrias tener en el mismo archivo pero aun asi aunque se pueda ver que es mas codigo pues en realidad yo siento que es mas ordenado