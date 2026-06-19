program act3;
type
 compra = record
  cod_videojuego : integer;
  cod_cliente : integer;
  mes : integer;
 end;

 compra2 = record
  cod_cliente : integer;
  mes : integer;
 end;

 Lista = ^nodoLista;
 
 nodoLista = record
	elem : compra2;
	sig : Lista;
 end;

 arbol = ^nodoArbol;
 
 nodoArbol = record
	cod : integer;
	pri : Lista;
	hi : arbol;
	hd : arbol;
 end;
	




procedure armarArbol(var a : arbol);

 procedure leerCompra (var c : compra);
 begin
  writeln('nuevo nodo');
  c.cod_cliente := Random(200);
  if (c.cod_cliente <> 0) then begin
   c.mes := Random(12) + 1;
   c.cod_videojuego := Random(200) + 1000;
   writeln(c.cod_videojuego);
  end;
 end;

 procedure agregarLista(var l : Lista; c2 : compra2);
 var
  aux : Lista;
 begin
  new(aux);
  aux^.elem := c2;
  aux^.sig := l;
  l := aux;
 end;

 procedure agregarArbol(var a : arbol; codigoVideojuego : integer; c2 : compra2);
 var
  l : Lista;
 begin
  if(a = nil) then begin
   new(a);
   a^.cod := codigoVideojuego;
   a^.pri := nil;
   l := a^.pri;
   
   agregarLista(l, c2);
   
   a^.pri := l;
  end
  else begin
   if(codigoVideojuego = a^.cod) then
    agregarLista(a^.pri, c2)
   else if(codigoVideojuego > a^.cod) then
    agregarArbol(a^.hd, codigoVideojuego, c2)
   else
    agregarArbol(a^.hi, codigoVideojuego, c2);
  end;
 end;

var
 c : compra;
 c2 : compra2;
begin
 a := nil;
 leerCompra(c);
 
 while(c.cod_cliente <> 0) do begin
  c2.cod_cliente := c.cod_cliente;
  c2.mes := c.mes;
  agregarArbol(a, c.cod_videojuego, c2);
  leerCompra(c);
 end;
end;

procedure informarLista(a : arbol; var l2 : Lista);

 function buscarLista(a : arbol; cod : integer) : Lista;
 begin
  if(a = nil) then
   buscarLista := nil
  else begin
   if(a^.cod = cod) then
    buscarLista := a^.pri
   else
    if(a^.cod > cod) then
     buscarLista := buscarLista(a^.hi, cod)
    else
     buscarLista := buscarLista(a^.hd, cod);
  end;
 end;

var
 cod : integer;
begin
 writeln('ingrese un codigo de videojuego');
 readln(cod);
 
 l2 := buscarLista(a, cod);
 
 if(l2 <> nil) then
  writeln('lista encontrada')
 else
  writeln('lista no encontrada');
end;

procedure informarCantClientes(l2 : Lista);

 function buscarMes(l2 : Lista; mes : integer) : integer;
 begin
  if(l2 = nil) then
   buscarMes := 0
  else begin
   if(l2^.elem.mes = mes) then
    buscarMes := 1 + buscarMes(l2^.sig, mes)
   else
    buscarMes := buscarMes(l2^.sig, mes);
  end;
 end;
 
 procedure imprimirLista(l2 :Lista);
 begin
  while(l2 <> nil) do begin
   writeln(l2^.elem.mes);
   l2 := l2^.sig;
  end;
 end;

var
 mes : integer;
 total : integer;
begin
 imprimirLista(l2);

 writeln('ingrese un mes');
 readln(mes);
 
 
 
 total := buscarMes(l2, mes);
 
 writeln('el total de clientes que compraron en ese mes es de: ', total);
end;


var
 a : arbol;
 l2 : Lista;
begin
 armarArbol(a); {a}
 
 informarLista(a, l2); {b}
 
 informarCantClientes(l2); {c}
end.
