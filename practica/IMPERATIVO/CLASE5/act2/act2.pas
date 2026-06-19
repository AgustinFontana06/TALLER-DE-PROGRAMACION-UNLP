program act2;
type
 subrango = 2015..2024;

 autos = record
	patente : integer;
	anio : subrango;
	marca : string;
	color : string;
	modelo : integer;
 end;
 
 arbol = ^nodoArbol;
 
 nodoArbol = record
	elem : autos;
	hi, hd : arbol;
 end;
 
 autos2 = record
	patente : integer;
	color : string;
 end;
 
 Lista = ^nodoLista;
 
 nodoLista = record
	elem : autos2;
	sig : Lista;
 end;
 
 arbol2 = ^nodoArbol2;
 
 nodoArbol2 = record
	marca : string;
	pri : Lista;
	hi, hd : arbol2;
 end; 
	
procedure armarArboles(var a : arbol; var a2 : arbol2);

 procedure leerAutos(var auto :autos);
 begin
  writeln('ingrese una patente');
  readln(auto.patente);
  if(auto.patente <> 0) then begin
   writeln('ingrese un año');
   readln(auto.anio);
   writeln('ingrese una marca');
   readln(auto.marca);
   writeln('ingrese un color');
   readln(auto.color);
   writeln('ingrese un modelo');
   readln(auto.modelo);
  end;
 end;

 procedure agregarLista(var l : Lista; auto2 : autos2);
 var
  aux : Lista;
 begin
  new(aux);
  aux^.elem := auto2;
  aux^.sig := l;
  l := aux;
 end;

 procedure armarArbol1(var a : arbol; auto : autos);
 begin
  if(a = nil) then begin
   new(a);
   a^.elem := auto;
   a^.hi := nil;
   a^.hd := nil;
  end
  else begin
   if(auto.patente >= a^.elem.patente) then
    armarArbol1(a^.hd, auto)
   else
    armarArbol1(a^.hi, auto);
  end;
 end;

 procedure armarArbol2(var a2 : arbol2; auto2 : autos2; marca : string);
 begin
  if(a2 = nil) then begin
   new(a2);
   a2^.marca := marca;
   a2^.pri := nil;
   agregarLista(a2^.pri, auto2);
   a2^.hd := nil;
   a2^.hi := nil;
  end
  else begin
   if(a2^.marca = marca) then
    agregarLista(a2^.pri, auto2)
   else if(marca > a2^.marca) then
    armarArbol2(a2^.hd, auto2, marca)
   else
    armarArbol2(a2^.hi, auto2, marca);
  end;
 end;

var
 auto : autos;
 auto2 : autos2;
begin
 a := nil;
 a2 := nil;

 leerAutos(auto);
 while(auto.patente <> 0) do begin
  auto2.patente := auto.patente;
  auto2.color := auto.color;
  
  armarArbol1(a, auto);
  armarArbol2(a2, auto2, auto.marca);
  leerAutos(auto);
 end;
end;
	
procedure retornarCantidadAutos(a : arbol);

 function buscarMarca(a : arbol; marca : string) : integer;
 begin
  if(a= nil) then
   buscarMarca := 0
  else begin
   if(a^.elem.marca = marca) then
    buscarMarca := 1 + buscarMarca(a^.hi, marca) + buscarMarca(a^.hd, marca)
   else
    buscarMarca := buscarMarca(a^.hi, marca) + buscarMarca(a^.hd, marca);
  end;
 end;

var
 marca : string;
 cant : integer;
begin
 writeln('ingrese una marca');
 readln(marca);
 
 cant := buscarMarca(a, marca);
 
 writeln('la cantidad de autos que se encontro con esa marca es de: ', cant);
end;
	
	
var
 a : arbol;
 a2 : arbol2;
begin
 armarArboles(a, a2); {a}
 retornarCantidadAutos(a); {b}
end.
