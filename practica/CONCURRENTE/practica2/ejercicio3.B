{Bienvenidos al entorno CMRE.
Lo siguiente es un cÃƒÂ³digo de ejemplo que implementa un
proceso que recibe un nÃƒÂºmero de avenida como parÃƒÂ¡metro,
se posiciona en esa avenida y la recorre.}

programa ejemplo
procesos
  proceso recogerFlores(ES flores : numero)
  comenzar
    mientras(HayFlorEnLaEsquina)
      tomarFlor
      flores := flores + 1 
  fin
  
  proceso recogerPapeles(ES papeles : numero)
  comenzar
    mientras(HayPapelEnLaEsquina)
      tomarPapel
      papeles := papeles + 1
  fin
  
  proceso recorrerA(ES papeles : numero)
  comenzar
    repetir 9
      recogerPapeles(papeles)
      mover
    recogerPapeles(papeles)
  fin
  
  proceso recorrerB(ES flores : numero)
  comenzar
    repetir 9
      recogerFlores(flores)
      mover
    recogerFlores(flores)
  fin
  
areas
  ciudad: AreaC (1,1,100,100)
robots
  robot robotA1
  variables
    papeles : numero
    av : numero
  comenzar
    derecha
    papeles := 0
    recorrerA(papeles)
    EnviarMensaje(papeles, A2)
    RecibirMensaje(papeles, A2)
    av := PosAv + 11
    Pos(av, PosCa)
    recorrerA(papeles)
    EnviarMensaje(papeles, A2)
  fin
  
  robot robotB1
  variables
    flores : numero
    av : numero
  comenzar
    derecha
    flores := 0
    recorrerB(flores)
    EnviarMensaje(flores, B2)
    RecibirMensaje(flores, B2)
    av := PosAv + 11
    Pos(av, PosCa)
    recorrerB(flores)
    EnviarMensaje(flores, B2)
  fin
  
  robot robotA2
  variables
    papeles : numero
    av : numero
  comenzar
    derecha
    RecibirMensaje(papeles, A1)
    recorrerA(papeles)
    EnviarMensaje(papeles, A1)
    RecibirMensaje(papeles, A1)
    av := PosAv + 11
    Pos(av, PosCa)
    recorrerA(papeles)
    Informar("total de PAPELES",papeles)
  fin
  
  robot robotB2
  variables
    flores : numero
    av : numero
  comenzar
    derecha
    RecibirMensaje(flores, B1)
    recorrerB(flores)
    EnviarMensaje(flores, B1)
    RecibirMensaje(flores, B1)
    av := PosAv + 11
    Pos(av, PosCa)
    recorrerB(flores)
    Informar("total de FLORES",flores)
  fin
variables
  A1: robotA1
  B1: robotB1
  A2: robotA2
  B2: robotB2
comenzar
  AsignarArea(A1, ciudad)
  AsignarArea(B1, ciudad)
  AsignarArea(A2, ciudad)
  AsignarArea(B2, ciudad)
  Iniciar(A1, 1,1)
  Iniciar(B1, 1,5)
  Iniciar(A2, 11,1)
  Iniciar(B2, 11,5)
fin
