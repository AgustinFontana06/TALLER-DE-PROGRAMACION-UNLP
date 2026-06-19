program ProgramaListasOrdenadas;
type
 listaN = ^puntero;
 
 puntero = record
	elem : integer;
	sig : listaN;
 end;

function buscarElementoOrdenado(pri : listaN; num : integer): boolean;
begin
 while(pri <> nil) and (pri^.elem <> num) do
 begin
  pri := pri^.sig;
 end;
 
 if (pri <> nil) and (pri^.elem = num) then
  buscarElementoOrdenado := true
 else
  buscarElementoOrdenado := false;
end;

procedure imprimirLista(pri : listaN);
begin
 while(pri <> nil) do
 begin
  writeln(pri^.elem);
  pri := pri^.sig;
 end;
end;

procedure ingresarOrdenado(var pri : listaN; ale : integer);
var
 nue, act, ant : listaN;
begin
 new(nue);
 nue^.elem := ale;
 nue^.sig := nil;
 
 act := pri;
 ant := nil;
 
 while (act <> nil) and (act^.elem < ale) do
 begin
  ant := act;
  act := act^.sig;
 end;
 
 if (ant = nil) then
 begin
  nue^.sig := pri;
  pri := nue;
 end
 else
 begin
  nue^.sig := act;
  ant^.sig := nue;
 end
end;

procedure cargarListaOrdenada(var pri : listaN);
var
 ale : integer;
begin
 pri := nil;
 ale := 100 + random(51);
 while(ale <> 120) do
 begin
  ingresarOrdenado(pri, ale);
  ale := 100 + random(51);
 end;
end;

var
 pri : listaN;
 num : integer;
begin
 randomize;
 cargarListaOrdenada(pri);
 writeln('la lista generada es: ');
 imprimirLista(pri);
 
 writeln('ingrese un valor');
 readln(num);
 if (buscarElementoOrdenado(pri, num)) then
	writeln('el elemento fue encontrado')
 else
	writeln('el elemento no fue encontrado');
end.
