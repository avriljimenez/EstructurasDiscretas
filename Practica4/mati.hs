data Matrioska = Mati | Cont Matrioska deriving (Eq, Show)

{-funcion: mayorIgual
  Descripcion: compara dos matrioscas y devuelve la matrioska que esta dentro
  uso: mayorIgual Mati Mati
        True
        mayorIgual ( Cont ( Cont Mati ) ) ( Cont ( Cont ( Cont Mati ) ) )
        False
-}

mayorIgual :: Matrioska -> Matrioska -> Bool
mayorIgual Mati Mati = True
mayorIgual Mati (Cont m2) = False
mayorIgual (Cont m1) Mati = True
mayorIgual (Cont m1) (Cont m2) = mayorIgual m1 m2

{- funcion: aplana
  Descripcion: convierte una matrioska anidada en una lista plana de todas las matrioskas que la componen, 
  desde la mas externa hasta la mas interna
  uso: aplana Mati
       [ Mati ]
       aplana ( Cont ( Cont Mati ) )
       [ Cont ( Cont Mati ) , Cont Mati Mati ]
-}

aplana :: Matrioska -> [Matrioska]
aplana Mati = [Mati]
aplana (Cont m) = (Cont m) : aplana m