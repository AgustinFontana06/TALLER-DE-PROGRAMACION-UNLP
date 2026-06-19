program act4;
type
 Lista = ^nodo;
 
 nodo = record
	elem : integer;
	sig : Lista;
 end;

procedure agregarAdelante(var pri : Lista; num : integer);
var
 aux : Lista;
begin
 new(aux);
 aux^.elem := num;
 aux^.sig := pri;
 pri := aux;
end;

procedure armarLista(var pri : Lista);
var
 num : integer;
begin
 readln(num);
 if num <> 0 then begin
  agregarAdelante(pri, num);
  armarLista(pri);
 end;
end;

procedure imprimirLista(pri : Lista);
begin
 if(pri <> nil) then begin
  writeln(pri^.elem);
  imprimirLista(pri^.sig);
 end
end;

procedure pasarBinario(num : integer; dig : integer);
begin
 if(num <> 0) then begin
  dig := num MOD 2;
  num := num DIV 2;
  pasarBinario(num, dig);
  write('');
  write(dig);
 end;
end;


procedure recorrerLista(pri : Lista);
var
 dig : integer;
begin
 dig := 0;
 if(pri <> nil) then begin
  writeln();
  write('el numero ', pri^.elem ,' en binario es ');
  write();
  pasarBinario(pri^.elem, dig);
  recorrerLista(pri^.sig);
 end;
end;

var
 pri : Lista;
begin
 pri := nil;
 armarLista(pri);
 writeln('mi lista:');
 imprimirLista(pri);
 writeln('mi lista en binario');
 recorrerLista(pri);
end.
