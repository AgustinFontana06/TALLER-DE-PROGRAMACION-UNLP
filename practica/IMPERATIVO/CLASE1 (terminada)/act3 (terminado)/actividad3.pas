program actividad3;
type
 subrango = 1..8;

 peliculas = record
	codigo_p : integer;
	codigo_g : subrango;
	puntaje : real;
 end;

 vcont = array[subrango] of peliculas;

 ListaPeli = ^nodo;
 
 nodo = record
	elem : peliculas;
	sig : ListaPeli;
 end;
 

procedure insertarAtras(var pri, ult : ListaPeli; p : peliculas);
var
 nue : ListaPeli;
begin
 new(nue);
 nue^.elem := p;
 nue^.sig := nil;
 if (pri = nil) then
  pri := nue
 else
  ult^.sig := nue;
 ult := nue;
end;
 
procedure leerPeliculas(var p : peliculas);
begin
 writeln('ingrese el codigo de la pelicula');
 readln(p.codigo_p);
 if(p.codigo_p <> -1) then
 begin
  writeln('ingrese el codigo de genero');
  readln(p.codigo_g);
  writeln('ingrese el puntaje');
  readln(p.puntaje);
 end;
end;
 
procedure armarLista(var pri : ListaPeli);
var
 p : peliculas;
 actual : subrango;
 ult : ListaPeli;
begin
 leerPeliculas(p);
 while(p.codigo_p <> -1) do
 begin
  actual := p.codigo_g;
  while(p.codigo_p <> -1) and (p.codigo_g = actual) do
  begin
   insertarAtras(pri, ult, p);
   leerPeliculas(p);
  end;
 end;
end;
 
procedure recorrerLista(pri : ListaPeli; var contMax, contMin : vcont; var dimLMax, dimLMin : integer);
var
 actual : subrango;
 max : real;
 min : real;
 entroMax, entroMin : boolean;
begin
 entroMax := false;
 entroMin := false;
 while (pri <> nil) do
 begin
  actual := pri^.elem.codigo_g;
  max := -999;
  min := 999;
  while (pri <> nil) and (pri^.elem.codigo_g = actual) do
  begin
   if(pri^.elem.puntaje > max) then begin
    max := pri^.elem.puntaje; 
    contMax[actual].codigo_p := pri^.elem.codigo_p;
    contMax[actual].puntaje := pri^.elem.puntaje;
    contMax[actual].codigo_g := pri^.elem.codigo_g;
    entroMax := true
   end;
   
   if(pri^.elem.puntaje < min) then begin
    min := pri^.elem.puntaje; 
    contMin[actual].codigo_p := pri^.elem.codigo_p;
    contMin[actual].puntaje := pri^.elem.puntaje;
    contMin[actual].codigo_g := pri^.elem.codigo_g;
    entroMin :=true;
   end;
   
   pri := pri^.sig;
  end;
  if (entroMin = true) then
   dimLMin := dimLMin + 1;
  entroMin := false;
  
  if (entroMax = true) then
   dimLMax := dimLMax + 1;
  entroMax := false;
 end;
end;
 
procedure ordenarVector(var cont : vcont; dimL : integer);
var
 i, j, pos : integer;
 item : peliculas;
begin
 for i:= 1 to dimL-1 do
 begin
  pos := i;
  for j:= i+1 to dimL do
  begin
   if(cont[j].puntaje < cont[pos].puntaje) then
    pos := j;
  end;
  
  item := cont[pos];
  cont[pos] := cont[i];
  cont[i] := item;
 end;
end;
 
procedure mostrarCodigos(contMax, contMin : vcont; dimLMax : integer);
begin

    writeln('codigo de la pelicula con menor puntaje: ', contMin[1].codigo_p);
 

    writeln('codigo de la pelicula con mayor puntaje: ', contMax[DimLMax].codigo_p);

end;
 
var
 pri : ListaPeli;
 contMax, contMin : vcont;
 dimLMax, dimLMin : integer;
begin
 pri := nil;
 dimLMax := 0;
 dimLMin := 0;
 armarLista(pri);
 recorrerLista(pri, contMax, contMin, dimLMax, dimLMin);
 ordenarVector(contMax, dimLMax);
 ordenarVector(contMin, dimLMin);
 mostrarCodigos(contMax, contMin, dimLMax);
end.
