{Bienvenidos al entorno CMRE.
Lo siguiente es un cÃ³digo de ejemplo que implementa un
proceso que recibe un nÃºmero de avenida como parÃ¡metro,
se posiciona en esa avenida y la recorre.}

programa ejemplo
procesos
  proceso recogerFlores(ES flores : numero)
  comenzar
    mientras(HayFlorEnLaEsquina)
      tomarFlor
      flores := flores + 1
  fin
  
  proceso recorrer(ES flores : numero)
  comenzar
    repetir 9
      recogerFlores(flores)
      mover
    recogerFlores(flores)
  fin
areas
  ciudad: AreaC (1,1,100,100)
robots
  robot fiscalizador
  variables
    f1, f2 : numero
    cantidad : numero
  comenzar
    RecibirMensaje(f1, *)
    RecibirMensaje(f2, *)
    si(f1 = f2)
      Informar("ambos r tienen la misma cantidad de flores", f1)
    sino
      si(f1 > f2)
        cantidad := f1 - f2
      si(f2 > f1)
        cantidad := f2 - f1
      Informar("el ganador gano con una diferencia de ", cantidad)
  fin
  
  robot juntadores
  variables  
    flores : numero
  comenzar
    flores := 0
    recorrer(flores)
    EnviarMensaje(flores, r1)
  fin
variables
  r1: fiscalizador
  r2 : juntadores
  r3 : juntadores
comenzar
  AsignarArea(r1, ciudad)
  AsignarArea(r2, ciudad)
  AsignarArea(r3, ciudad)
  Iniciar(r1, 2,1)
  Iniciar(r2, 1,1)
  Iniciar(r3, 2,11)
fin