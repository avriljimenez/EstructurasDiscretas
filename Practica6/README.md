## objetivo:
utilizar la recursion para crear funciones de arboles binarios, conocer las diferencias entre fold y foldr y saber cuales son las ventajas al momento de utilizar cada uno, crear arboles binarios por medio de mermaid

## tiempo requerido:
aproximadamente 5 dias 

### sitaxis:

construye las representaciones gráficas de dos árboles binarios, cada árbol debe tener entre 3 y 5 niveles.

1. 

```mermaid
graph TB
A((8)) --> B((3))
A((8)) --> C((10))
B((3)) --> D((1))
B((3)) --> E((6))
```

2. 

```mermaid
graph TB
A((4)) --> B((5))
A((4)) --> C((11))
B((5)) --> D((3))
B((5)) --> E((9))
C((11)) --> F((2))
C((11)) --> G((7))
D((3)) --> H((6))
```

### representacion visual de los sig. arboles:

1. AB 4 Vacio (AB 3 Vacio (AB 5 Vacio Vacio))
```mermaid
graph TB
A((4)) --> B((3))
B((3)) --> C((5))
```
2. AB 3 (AB 7 (AB 12 Vacio Vacio) Vacio) (AB 6 (AB 11 Vacio Vacio) (AB 10 Vacio
Vacio))

```mermaid
graph TB
A((3)) --> B((7))
B((7)) --> C((12))
A((3)) --> D((6))
D((6)) --> F((11))
D((6)) --> G((10))
```
3. AB 8 (AB 6 (AB 1 Vacio (AB 4 (AB 2 Vacio Vacio) Vacio)) (AB 7 Vacio Vacio))
(AB 15 Vacio Vacio)

```mermaid
graph TB
A((8)) --> B((6))
B((6)) --> C((1))
B((6)) --> D((7))
C((1)) --> E((4))
E((4)) --> F((2))
A((8)) --> G((15))
```

### preguntas:

1. ListaArbol: ¿Que sucede cuando la lista no esta ordenada y cuando lo esta?

Si esta ordenada de menor a mayor se va todo a la derecha (listaArbol[1,2,3,4,5] da AB 1 Vacio (AB 2 Vacio (AB 3 Vacio (AB 4 Vacio (AB 5 Vacio Vacio)))) 5 niveles sin hijos izquierdos) y de mayor a menor todo a la izquierda pero si no está ordenada se reparte en los dos lados (listaArbol [5,3,7,1,9], 3 niveles)


2. De acuerdo con el ejemplo de la función foldl o foldr, ¿el árbol resultante
es un BST balanceado?

Es un BST con ambos pero no queda balanceado por que esBalanceado da False y en la lista [8,6,1,4,12,7,15,9,3] foldr lo inserta desde el final y con  foldl desde el inicio y en ambos el InOrden da [1,3,4,6,7,8,9,12,15]


3. De manera conceptual, ¿cuál sería la idea para que foldr o foldl nos ayude a insertar BST balanceados?

primero se ordena la lista y se reacomoda poniendo primero el elemento de en medio como raíz y luego el de en medio de cada mitad de forma sucesiva, con foldl ese elemento va al principio porque inserta de izquiera a derecha y con foldr se voltea la lista porque lo inserta desde el final.

4. ¿Cuáles son las ventajas que tienen las funciones foldl sobre foldr?

A diferencia de foldr que lo que hace es procesar la lista desde el final deja como raíz el último elemento y deja operaciones pendientes por cada elemento foldl recorre la lista en su orden original usando un acumulador y recursión de cola (tail), dejando el primer elemento como raíz, igual que listaArbol.


5. ¿Cuáles son las ventajas que tienen las funciones foldr sobre foldl?

foldr puede trabajar con listas infinitas se puede deteners cuando ya no necesita el resto y tambien conservar el orden original de los elementos al momento de construir una lista nueva, mientras que foldl siempre debe recorrer toda la lista antes de dar un resultado





### referencias:

Cruz Gonzalez, I. J. (2026). lab-discretas: arbolesHaskell_6 [Repositorio de GitHub]. GitHub. Recuperado el 15 de diciembre de 2026, de https://github.com/1rv1nn/lab-discretas/tree/main/arbolesHaskell_6

Haskell Wiki. (s.f.). Foldr Foldl Foldl'. Recuperado el 15 de diciembre de 2026, de https://wiki.haskell.org/Foldr_Foldl_Foldl%27


