{Bienvenidos al entorno CMRE.
Lo siguiente es un cÃƒÂ³digo de ejemplo que implementa un
proceso que recibe un nÃƒÂºmero de avenida como parÃƒÂ¡metro,
se posiciona en esa avenida y la recorre.}

programa ejemplo
procesos
  proceso juntarFlores(ES f : numero)
  comenzar
    mientras(HayFlorEnLaEsquina)
      tomarFlor
      f := f+1
  fin
  proceso recorridoR1(ES f:numero)
  comenzar
    repetir 9
      juntarFlores(f)
      mover
  fin
areas
  area1: AreaP (1,1,1,10)
  area2 : AreaP(2,11,2,20)
  area3:AreaP(3,21,3,30)
  area4:AreaP(4,31,4,40)
  area5:AreaP(5,41,5,50)
  area6:AreaP(6,51,6,60)
  areaFiscal : AreaP(2,1,2,1)
robots
  robot juntador
  variables
    flores : numero
    cantidad: numero
    id:numero
  comenzar
    flores:=0
    recorridoR1(flores)
    EnviarMensaje(flores,r3)
  fin
  robot fiscal
  variables
    f : numero
    id : numero
    Max:numero
  comenzar
    Max:=0
    repetir 6
      RecibirMensaje(f,*)
      si(f > Max)
        Max:=f
    Informar("cantidad de flores maximas ",Max)
  fin
variables
  r1:juntador
  r2:juntador
  r3:fiscal
  r4:juntador
  r5:juntador
  r6:juntador
  r7:juntador
comenzar
  AsignarArea(r1, area1)
  AsignarArea(r2,area2)
  AsignarArea(r3,areaFiscal)
  AsignarArea(r4,area3)
  AsignarArea(r5,area4)
  AsignarArea(r6,area5)
  AsignarArea(r7,area6)
  Iniciar(r1,1,1)
  Iniciar(r2,2,11)      
  Iniciar(r3,2,1)  
  Iniciar(r4,3,21)
  Iniciar(r5,4,31)
  Iniciar(r6,5,41)
  Iniciar(r7,6,51)
fin