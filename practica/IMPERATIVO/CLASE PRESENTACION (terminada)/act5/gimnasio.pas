program gimnasio.pas;
type
 subrango = 0..500;
 subrango2 = 1..5;
 
 asistencia = record
	dia : integer;
	mes : integer;
	ano : integer;
	numCliente: subrango;
	actividad : subrango2;
 end;
 
 vcont = array[subrango2] of integer;
 
 ListaAsistencias = ^nodo;
 
 nodo = record
	elem : asistencia;
	sig : ListaAsistencias;
 end;
 
procedure ingresarOrdenado(var pri : ListaAsistencias; a : asistencia);
var
 nue, act, ant : ListaAsistencias;
begin
 new(nue);
 nue^.elem := a;
 act := pri;
 while(act <> nil) and (act^.elem.numCliente < a.numCliente) do begin
  ant := act;
  act := act^.sig;
 end;
 if(act = pri) then 
  pri := nue
 else
  ant^.sig := nue;
 nue^.sig := act;
end;
 
procedure leerAsistencias(var a : asistencia);
 var
  ale : integer;
 begin
  ale := random(500 - 1 + 1) + 1;
  if(ale <> 0) then begin
   a.numCliente := ale;
   ale := random(30 -1 +1) +1;
   a.dia := ale;
   ale := random(12 - 1 + 1) + 1;
   a.mes := ale;
   ale := random(2025 - 1925 + 1) + 1;
   a.ano := ale;
   ale := random(5 - 1 + 1) + 1;
   a.actividad := ale;
  end;
 end;
 
 
procedure armarLista(var pri : ListaAsistencias);
var
 a : asistencia;
begin
 leerAsistencias(a);
 while(a.numCliente <> 0) do begin
  randomize;
  ingresarOrdenado(pri, a);
  leerAsistencias(a);
 end;
end;

procedure imprimirLista(pri : ListaAsistencias);
begin
 while(pri <> nil) do begin
  writeln(pri^.elem.dia);
  writeln(pri^.elem.mes);
  writeln(pri^.elem.ano);
  writeln(pri^.elem.numCliente);
  writeln(pri^.elem.actividad);
  
  pri := pri^.sig;
 end;
end;

procedure contarAsistencias(pri : ListaAsistencias; numero : subrango; var cant : integer);
begin
 cant := 0;
 while(pri <> nil) do begin
  if(pri^.elem.numCliente = numero) then
   cant := cant + 1;
  pri := pri^.sig;
 end;
end;

procedure inicializarVector(var cont : vcont);
var
 i : integer;
begin
 for i:=1 to 5 do begin
  cont[i] := 0;
 end;
end;

procedure contarActividad(pri : ListaAsistencias; var cont : vcont; var actividadMax : integer);
var
 i : integer;
 max : integer;
begin
 while(pri <> nil) do begin
  cont[pri^.elem.actividad] := cont[pri^.elem.actividad] + 1;
 end;
 
 max := -999;
 for i:=1 to 5 do begin
  if (cont[i] > max) then
   max := cont[i];
   actividadMax := i;
 end;
end;

var
 pri : ListaAsistencias;
 numero : subrango;
 cant, actividadMax : integer;
 cont : vcont;
begin
 pri := nil;
 armarLista(pri);
 imprimirLista(pri);
 
 writeln('ingrese un numero de cliente');
 readln(numero);
 
 contarAsistencias(pri, numero, cant);
 writeln('cantidad de asistencias para {numero} es de: ', cant);
 
 inicializarVector(cont);
 contarActividad(pri, cont, actividadMax);
 
 writeln('la actividad con mayor cantidad de asistencias es: ', actividadMax);
end.
