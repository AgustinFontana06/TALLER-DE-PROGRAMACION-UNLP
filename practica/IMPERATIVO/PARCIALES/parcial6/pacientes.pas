program pacientes;
type
 subrango = 1..15;
 
 atenciones = record
	dni : integer;
	mes : integer;
	cod : subrango; 
 end;
 
 atencionesArbol = record
	dni : integer;
	cant : integer;
 end;
 
 arbol = ^nodoArbol;
 
 nodoArbol = record
	elem : atencionesArbol;
	hi, hd : arbol;
 end;
 
 vector = array[subrango] of integer;
 
procedure armarEstructuras(var a : arbol; var v : vector);

 procedure inicializarVector(var v : vector);
 var
  i : integer;
 begin
  for i:=1 to 15 do
   v[i] := 0;
 end;

 procedure leerAtenciones(var atencion : atenciones);
 begin
  writeln('nueva atencion leida');
  atencion.mes := Random(13);
  if(atencion.mes <> 0) then begin
   atencion.dni := Random(10) + 1;
   atencion.cod := Random(15) + 1;
  end;
 end;

 procedure agregarArbol(var a : arbol; dni : integer);
 begin
  if(a = nil) then begin
   new(a);
   a^.elem.dni := dni;
   a^.elem.cant := 1;
   a^.hi := nil;
   a^.hd := nil;
  end
  else begin
   if(a^.elem.dni = dni) then
    a^.elem.cant := a^.elem.cant + 1
   else if(dni > a^.elem.dni) then
    agregarArbol(a^.hd, dni)
   else
    agregarArbol(a^.hi, dni);
  end;
 end;

 procedure agregarVector(var v : vector; codigo : subrango);
 begin
  v[codigo] := v[codigo] + 1;
 end;

 procedure mostrarArbol(a : arbol);
 begin
  if(a <> nil) then begin
   mostrarArbol(a^.hi);
   writeln('dni: ', a^.elem.dni);
   writeln('cantidad de atenciones: ', a^.elem.cant);
   mostrarArbol(a^.hd);
  end;
 end;

 procedure mostrarVector(v : vector);
 var
  i : integer;
 begin
  for i:=1 to 15 do 
   writeln('posicion numero ', i, ' : ', v[i]);
 end;

var
 atencion : atenciones;
begin
 inicializarVector(v);
 
 leerAtenciones(atencion);
 while(atencion.mes <> 0) do begin
  agregarArbol(a, atencion.dni);
  agregarVector(v, atencion.cod);
  leerAtenciones(atencion);
 end;
 
 writeln();
 writeln('Arbol:');
 mostrarArbol(a);
 writeln();
 writeln('vector:');
 mostrarVector(v);
end;
 
procedure retornarCantPacientesRango(a : arbol);

 function buscarPacientes(a : arbol; dni1, dni2, valor : integer) : integer;
 begin
  if(a = nil) then
   buscarPacientes := 0
  else begin
   if(a^.elem.dni > dni1) and (a^.elem.dni < dni2) then begin
    if(a^.elem.cant > valor) then
     buscarPacientes := 1 + buscarPacientes(a^.hi, dni1, dni2, valor) + buscarPacientes(a^.hd, dni1, dni2, valor)
    else
     buscarPacientes := buscarPacientes(a^.hi, dni1, dni2, valor) + buscarPacientes(a^.hd, dni1, dni2, valor);
   end
   else begin
    if(a^.elem.dni < dni1) then
     buscarPacientes := buscarPacientes(a^.hd, dni1, dni2, valor)
    else
     buscarPacientes := buscarPacientes(a^.hi, dni1, dni2, valor);
   end;
  end;
 end;

var
 dni1, dni2 : integer;
 valor : integer;
 cant : integer;
begin
 writeln('ingrese un dni');
 readln(dni1);
 writeln('ingrese otro dni');
 readln(dni2);
 writeln('ahora ingrese un valor');
 readln(valor);
 
 cant := buscarPacientes(a, dni1, dni2, valor);
 writeln('la cantidad de pacientes el cual su dni esta en el rango y su cantidad de atenciones supera el valor ingresado es de : ',cant);
end;
 
procedure retornarCantidadDiagnosticos(v : vector);

 function buscarDiagnosticos(v : vector; pos : integer) : integer;
 begin
  if(pos <= 15) then begin
   if(v[pos] = 0) then
    buscarDiagnosticos := buscarDiagnosticos(v, pos + 1) + 1
   else
    buscarDiagnosticos := buscarDiagnosticos(v, pos + 1);
  end;
 end;
 
var
 totalDiagnosticos : integer;
begin
 totalDiagnosticos := buscarDiagnosticos(v, 1);
 
 writeln();
 writeln('vector: ');
 writeln('el total de diagnosticos el cual su cantidad de atenciones es 0 es de: ', totalDiagnosticos);
end;
 
var
 a : arbol;
 v : vector;
begin
 randomize;
 armarEstructuras(a, v); {a, tarde 10 minutos :)}
 
 retornarCantPacientesRango(a); {b, tarde 8 minutos :D}
 
 retornarCantidadDiagnosticos(v); {c, tarde 6 minutos :0}
 
 {despues de varias correcciones lo termine on un total de 35 minutos}
end.
