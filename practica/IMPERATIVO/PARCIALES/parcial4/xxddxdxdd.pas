program parcial;
type
 subrango = 1..31;
 subrango2 = 1..12;

 compras = record
	codVideojuego : integer;
	codCliente : integer;
	dia : subrango;
	mes : subrango2;
 end;

 Lista = ^nodoLista;
 
 nodoLista = record
	elem : compras;
	sig : Lista;
 end;

 arbol = ^nodoArbol;
 
 nodoArbol = record
	elem : compras;
	hi, hd : arbol;
 end;
 
 vector = array[subrango] of integer;
 
procedure armarEstructuras(var a : arbol; var v : vector);

 procedure inicializarVector(var v : vector);
 var
  i : integer;
 begin
  for i:=1 to 12 do
   v[i] := 0;
 end;

 procedure leerCompras(var c : compras);
 begin
  c.codCliente := Random(100);
  if(c.codCliente <>0) then begin
   c.dia := Random(31) + 1;
   c.mes := Random(12) + 1;
   c.codVideojuego := Random(20000) + 1;
  end;
 end;

 procedure agregarArbol(var a : arbol; c : compras);
 begin
  if(a = nil) then begin
   new(a);
   a^.elem := c;
   writeln('codigo de cliente: ', c.codCliente);
   a^.hd := nil;
   a^.hi := nil;
  end
  else begin
   if(c.codCliente >= a^.elem.codCliente) then
    agregarArbol(a^.hd, c)
   else
    agregarArbol(a^.hi, c);
  end;
 end;

 procedure armarVector(var v : vector; mes : integer);
 begin
  v[mes]:= v[mes] + 1;
 end;

 procedure armarArbolyVector(var a : arbol; var v : vector);
 var
  c : compras;
 begin
  leerCompras(c);
  while(c.codCliente <> 0) do begin
   writeln('nueva compra agregado');
   agregarArbol(a, c);
   armarVector(v, c.mes);
   leerCompras(c);
  end;
 end; 
   
 procedure imprimirVector(v : vector);
 var
  i : integer;
 begin
  writeln('vector armado :');
  for i:=1 to 12 do
   writeln(v[i]);
 end;
   
begin
 inicializarVector(v);
 armarArbolyVector(a, v);
 imprimirVector(v);
end; 

procedure retornarCompras(a : arbol);

 procedure agregarLista(var pri, ult : Lista; elemento :compras);
 var
  aux : Lista;
 begin
  new(aux);
  aux^.elem := elemento;
  aux^.sig := nil;
  if(pri = nil) then
   pri := aux
  else
   ult^.sig := aux;
  ult := aux;
 end;

 procedure buscarCompras(a : arbol; codigo : integer; var pri, ult : Lista);
 begin
  if(a <> nil) then begin
   if(a^.elem.codCliente = codigo) then
    agregarLista(pri, ult, a^.elem);
   buscarCompras(a^.hd, codigo, pri, ult);
   buscarCompras(a^.hi, codigo, pri, ult);
  end;
 end;

 procedure imprimirLista(pri : Lista);
 var
  c : integer;
 begin
  c :=1;
  if(pri = nil) then
   writeln('no se encontro el cliente')
  else begin
   while(pri <> nil) do begin
    writeln('producto numero ', c);
    writeln('codigo de videojuego: ', pri^.elem.codVideojuego);
    writeln('codigo de cliente: ', pri^.elem.codCliente);
    writeln('mes: ', pri^.elem.mes);
    writeln('dia: ', pri^.elem.dia);
    
    pri := pri^.sig;
    
    c := c+1
   end;
  end;
 end;

var
 codigo : integer;
 pri, ult : Lista;
begin
 writeln('ingrese un codigo de cliente');
 readln(codigo);
 pri := nil;
 
 buscarCompras(a, codigo, pri, ult);
 
 imprimirLista(pri);
end;
 
procedure ordenarVector(var v : vector);
var
 i, j, pos : integer;
 item : integer;
begin
 for i:= 1 to 11 do begin
  pos := i;
  for j:= i+1 to 12 do begin
   if(v[pos] < v[j]) then
    pos := j
  end;
  
  item := v[pos];
  v[pos] := v[i];
  v[i] := item;
 end;
end;
 
procedure mostrarVector(v : vector);
var
 i : integer;
begin
 writeln('vector ordenado');
 for i:=1 to 12 do 
  writeln(v[i]);
end;
 
var
 a : arbol;
 v : vector;
begin
 randomize;
 armarEstructuras(a, v); {a}
 retornarCompras(a); {b}
 ordenarVector(v); {c}
 mostrarVector(v);
end.
