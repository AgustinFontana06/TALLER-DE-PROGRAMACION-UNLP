program actividad4;
type
 reclamo = record
	cod : integer;
	dni : integer;
	anio : integer;
	tipo : string;
 end;
 
 reclamoArbol = record
	cod : integer;
	anio : integer;
	tipo : string;
 end;
 
 Lista2 = ^nodoLista2;
 
 nodoLsta2 = record
	elem : integer;
	sig : Lista2;
 end;
 
 Lista = ^nodoLista;
 
 nodoLista = record
	elem : reclamoArbol;
	sig : Lista;
 end;
 
 arbol = ^nodoArbol;
 
 nodoArbol = record
	dni : integer;
	pri : Lista;
	cantTotal : integer;
	hi, hd : arbol;
 end;
 
procedure armarArbol(var a : arbol);

 procedure leerReclamo(var r : reclamo);
 begin
  writeln('ingrese un codigo');
  readln(r.cod);
  if(r.cod <> 0) then begin
   writeln('ingrese un dni');
   readln(r.dni);
   writeln('ingrese un año');
   readln(r.anio);
   writeln('ingrese el tipo de reclamo');
   readln(r.tipo);
  end;
 end;

 procedure agregarLista(var l : Lista; r2 : reclamoArbol);
 var
  aux : Lista;
 begin
  new(aux);
  aux^.elem := r2;
  aux^.sig := l;
  l := aux;
 end;

 procedure agregarArbol(var a : arbol; r : reclamo; r2 : reclamoArbol);
 var
  nodo : Lista;
 begin
  if(a = nil) then begin
   new(a);
   a^.dni := r.dni;
   a^.cantTotal := 1;
   a^.pri := nil;
   agregarLista(a^.pri, r2);
   a^.hi := nil;
   a^.hd := nil;
  end
  else if(r.dni > a^.dni) then 
   agregarArbol(a^.hd, r, r2)
  else if(r.dni = a^.dni) then begin
    a^.cantTotal := a^.cantTotal + 1;
    agregarLista(a^.pri, r2);
  end
  else
     agregarArbol(a^.hi, r, r2);
end;

var
 r : reclamo;
 r2 : reclamoArbol;
begin
 leerReclamo(r);
 while(r.cod <> 0) do begin
  r2.cod := r.cod;
  r2.anio := r.anio;
  r2.tipo := r.tipo;
  agregarArbol(a, r, r2);
  leerReclamo(r);
 end;
end;
 
procedure informarCantidadReclamos(a : arbol);

 procedure recorrerLista(l : Lista; var total : integer);
 begin
  while(l <> nil) do begin
   total := total + 1;
   l := l^.sig;
  end;
 end;

 procedure buscarDni(a : arbol; dni : integer; var total : integer);
 begin
  if(a <> nil) then begin
   if(a^.dni = dni) then
    recorrerLista(a^.pri, total);
   if(a^.dni < dni) then
    buscarDni(a^.hd, dni, total);
   else
    buscarDni(a^.hi, dni, total);
  end;
 end;

var
 dni : integer;
 total : integer;
begin
 writeln('ingrese un dni');
 readln(dni);
 
 total := 0;
 buscarDni(a, dni, total);
 writeln('la cantidad total de reclamos efectuados por ese dni es de: ', total);
end;
 
procedure informarCantidadReclamosRango(a : arbol);

 procedure recorrerLista(l : Lista; var total : integer);
 begin
  while(l <> nil) do begin
   total := total + 1;
   l := l^.sig;
  end;
 end;

 procedure buscarDniRango(a : arbol; dni1, dni2 : integer; var total : integer);
begin
  if (a <> nil) then begin
    if (a^.dni < dni1) then
      buscarDniRango(a^.hd, dni1, dni2, total)
    else if (a^.dni > dni2) then
      buscarDniRango(a^.hi, dni1, dni2, total)
    else begin
      recorrerLista(a^.pri, total);
      buscarDniRango(a^.hi, dni1, dni2, total);
      buscarDniRango(a^.hd, dni1, dni2, total);
    end;
  end;
end;

var
 dni1, dni2 : integer;
 total : integer;
begin
 writeln('ingrese un dni');
 readln(dni1);
 writeln('ingrese otro dni');
 readln(dni2);
 
 total := 0;
 buscarDni(a, dni1, dni2, total);
 writeln('la cantidad total de reclamos efecuados entre esos 2 dni es de: ', total);
end;
 
procedure informarCodigos(a : arbol);

 procedure agregarLista(cod : integer; var l2 : Lista2);
 var
  aux : Lista2;
 begin
  new(aux);
  aux^.elem := cod;
  aux^.sig := l2;
  l2 := aux;
 end;

 procedure recorrerLista(pri : Lista; var l2 : Lista2; anio : integer);
 begin
  while(pri <> nil) do begin
   if(pri^.elem.anio = anio) then
    agregarLista(pri^.elem.cod, l2);
   pri := pri^.sig;
  end;
 end;

 procedure buscarAnio(a : arbol; var l2 : Lista2, anio : integer);
 begin
  if(a <> nil) then begin
   recorrerLista(a^.pri, l2, anio);
  buscarAnio(a^.hi, l2, anio);
  buscarAnio(a^.hd, l2, anio);
  end;
 end;

 procedure mostrarLista(l2 : Lista2);
 begin
  while(l2 <> nil) do begin
   writeln(l2^.elem);
   l2 := l2^.sig;
  end;
 end;
var
 anio : integer;
 l2 : Lista2;
begin
 writeln('ingrese un año');
 readln(anio);
 
 l2 := nil;
 buscarAnio(a, l2, anio);
 
 mostrarLista(l2);
end;
 
var
 a : arbol;
begin
 armarArbol(a); {a}
 informarCantidadReclamos(a); {b}
 informarCantidadReclamosRango(a); {c}
 informarCodigos(a); {d}
end.
