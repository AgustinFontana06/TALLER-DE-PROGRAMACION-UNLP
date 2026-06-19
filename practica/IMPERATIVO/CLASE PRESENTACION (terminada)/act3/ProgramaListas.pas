program Listas;
type
 listaN = ^puntero;
 
 puntero = record
	elem : integer;
	sig : listaN;
 end;

function buscarElemento(pri : listaN; num : integer): boolean;
begin
 while(pri <> nil) and (pri^.elem <> num) do
 begin
  pri := pri^.sig;
 end;
 
 if (pri <> nil) and (pri^.elem = num) then
  buscarElemento := true
 else
  buscarElemento := false;
end;

procedure imprimirLista(pri : listaN);
begin
 while(pri <> nil) do
 begin
  writeln(pri^.elem);
  pri := pri^.sig;
 end;
end;

procedure cargarLista(var pri : listaN);
var
 ale : integer;
 aux, ult : listaN;
begin
 pri := nil;
 ult := nil;
 ale := 100 + random(51);
 while(ale <> 120) do
 begin
  new(aux);
  aux^.elem := ale;
  aux^.sig := nil;
  
  if (pri = nil) then
	pri := aux
  else
    ult^.sig := aux;
  
  ult := aux;
  ale := 100 + random(51);
 end;
end;

var
 pri : listaN;
 num : integer;
begin
 randomize;
 cargarLista(pri);
 writeln('la lista generada es: ');
 imprimirLista(pri);
 
 writeln('ingrese un valor');
 readln(num);
 if (buscarElemento(pri, num)) then
	writeln('el elemento fue encontrado')
 else
	writeln('el elemento no fue encontrado');
end.
