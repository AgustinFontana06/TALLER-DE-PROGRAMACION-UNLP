program parciallllll;
type
 subrango = 1..6;

 atenciones = record
	matricula : integer;
	dni : integer;
	dia : integer;
	diagnostico: subrango;
 end;
 
 Lista = ^nodoLista;
 
 nodoLista = record
	elem : integer;
	sig : Lista;
 end;
 
 arbol = ^nodoArbol;
 
 nodoArbol = record
	matricula : integer;
	l : Lista;
	hi, hd : arbol;
 end;
 
 generos = record 
	tipo : char;
	pri : Lista;
 end;
 
 vector = array[subrango] of generos;
 
 vector2 = array[subrango] of char;
 
procedure armarEstructuras(var a : arbol; var v : vector; var v2 : vector2);

 procedure inicializarVector(var v : vector; v2 : vector2);
 var
  i : integer;
 begin
  for i:=1 to 6 do begin
   v[i].tipo := v2[i];
   v[i].pri := nil;
  end;
 end;
 
 procedure inicializarVector2(var v2 : vector2);
 begin
  v2[1] := 'A';
  v2[2] := 'B';
  v2[3] := 'C';
  v2[4] := 'D';
  v2[5] := 'E';
  v2[6] := 'F';
 end;
 
 procedure leerAtenciones(var atencion : atenciones);
 begin
  writeln('nueva atencion leida');
  atencion.dni := Random(10);
  if(atencion.dni <> 0) then begin
   atencion.matricula := Random(100) + 1;
   atencion.dia := Random(31) + 1;
   atencion.diagnostico := Random(6) + 1;
  end;
 end;

 procedure agregarLista(var pri : Lista);
 var
  aux : Lista;
 begin
  new(aux);
  aux^.elem := 1;
  aux^.sig := pri;
  pri := aux;
 end;

 procedure agregarArbol(var a : arbol; atencion : atenciones);
 begin
  if(a = nil) then begin
   new(a);
   a^.matricula := atencion.matricula;
   a^.l := nil;
   agregarLista(a^.l);
   a^.hi := nil;
   a^.hd := nil;
  end
  else begin
   if(a^.matricula = atencion.matricula) then 
    a^.l^.elem := a^.l^.elem + 1
   else if(atencion.matricula > a^.matricula) then
    agregarArbol(a^.hd, atencion)
   else
    agregarArbol(a^.hi, atencion);
  end;
 end;

 procedure agregarVector(var pri : Lista; atencion : atenciones);
 var
  aux : Lista;
 begin
  new(aux);
  aux^.elem := atencion.dni;
  aux^.sig := pri;
  pri := aux; 
 end;

var
 atencion : atenciones;
begin
 a := nil;
 inicializarVector2(v2);
 inicializarVector(v, v2);

 
 leerAtenciones(atencion);
 while(atencion.dni <> 0) do begin
  agregarArbol(a, atencion);
  agregarVector(v[atencion.diagnostico].pri, atencion);
  
  leerAtenciones(atencion);
 end;
end;
 
procedure mostrarEstructuras(a : arbol; v : vector);

 procedure mostrarLista(pri : Lista);
 begin
  writeln('lista');
  while(pri <> nil) do begin
   writeln(pri^.elem);
   pri := pri^.sig;
  end;
 end;

 procedure mostrarArbol(a : arbol);
 begin
  if(a <> nil)then begin
   mostrarArbol(a^.hi);
   writeln('matricula', a^.matricula);
   mostrarLista(a^.l);
   mostrarArbol(a^.hd);
  end;
 end;

 procedure mostrarVector(v : vector);
 var 
  i : integer;
 begin
  writeln('vector');
  for i:=1 to 6 do begin
   writeln(v[i].tipo);
   mostrarLista(v[i].pri);
  end;
 end;

begin
 writeln('arbol');
 mostrarArbol(a);
 writeln('vector');
 mostrarVector(v);
end;
 
procedure retornarCantAtenciones(a : arbol);

 function buscarMatriculaSuperior(a : arbol; matricula : integer) : integer;
 begin
  if(a = nil) then 
   buscarMatriculaSuperior := 0
  else begin
   if(a^.matricula > matricula) then
    buscarMatriculaSuperior := a^.l^.elem + buscarMatriculaSuperior(a^.hi, matricula)+ buscarMatriculaSuperior(a^.hd, matricula)
   else begin
    buscarMatriculaSuperior := buscarMatriculaSuperior(a^.hd, matricula);
   end;
  end;
 end;

var
 matricula : integer;
 total : integer;
begin
 writeln('ingrese una matricula');
 readln(matricula);
 total := buscarMatriculaSuperior(a, matricula);
 
 writeln('la cantidad total de atenciones realizadas por medicos con matricula superior a la ingresada es de: ', total);
end;
 
procedure retornarDiagnosticoMayor(var v : vector; v2 : vector2);

 procedure ordenarVector(var v : vector);
 var
  i, j, pos : integer;
  item : generos;
 begin
  for i:= 1 to 5 do begin
   pos := i;
   for j:= i + 1 to 6 do begin
    if(v[pos].tipo < v[j].tipo) then
     pos := j;
   end;sss
   item := v[pos];
   v[pos] := v[i];
   v[i] := item; 
  end;
 end;

 procedure mostrarVectorOrdenado(v : vector);
 var
  i : integer;
 begin
  writeln('vector ordenado');
  for i:=1 to 6 do begin
   writeln('tipo: ', v[i].tipo);
   writeln('cantidad: ', v[i].pri^.elem);
  end;
 end;

 procedure buscarDiagnostico(v : vector; var d : char; var max : integer; i : integer; v2 : vector2);
 begin
  if(i <= 6) then begin
   if(v[i].pri^.elem > max) then begin
    max := v[i].pri^.elem;
    d := v2[i];
   end;
   buscarDiagnostico(v, d, max, i + 1, v2);
  end;
 end;

var
 d : char;
 max : integer;
 i : integer;
begin
 i := 1;
 max := -9999;
 ordenarVector(v);
 mostrarVectorOrdenado(v);
 buscarDiagnostico(v, d, max, i, v2);
 
 writeln('el diagnostico con mayor cantidad de pacientes es: ', d);
end;
 
var
 a : arbol;
 v : vector;
 v2 : vector2;
begin
 randomize;
 
 armarEstructuras(a, v, v2); {a}
 
 mostrarEstructuras(a, v);
 
 retornarCantAtenciones(a); {b}
 
 retornarDiagnosticoMayor(v, v2); {c}
end.
