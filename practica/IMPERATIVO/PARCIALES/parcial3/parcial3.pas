program parcial3;
type
 rangoDias = 1..31;
 compras = record
	cod : integer;
	dia : rangoDias;
	cantProductos : integer;
	monto : real;
 end;
 
 compras2 = record
	dia : rangoDias;
	cantProductos : integer;
	monto : real;
 end;
 
 Lista = ^nodoLista;
 
 nodoLista = record
	elem : compras2;
	sig : Lista;
 end;
 
 arbol = ^nodoArbol;
 
 nodoArbol = record
	cod : integer;
	pri : Lista;
	hi, hd : arbol;
 end;

procedure armarArbol(var a : arbol);

 procedure leerCompras(var c : compras);
 begin
  c.cantProductos := Random(30);
  if(c.cantProductos <> 0) then begin
   c.cod := 1 + Random(90);
   c.dia := 1 + Random(31);
   c.monto := 150 + Random(8000);
  end;
 end;

 procedure agregarLista(var l : Lista; c2 : compras2);
 var
  aux : Lista;
 begin
  new(aux);
  aux^.elem := c2;
  aux^.sig := l;
  l := aux;
 end;

 procedure agregarArbol(var a : arbol; c : compras; c2 : compras2);
 begin
  if(a = nil) then begin
    new(a);
    a^.cod := c.cod;
    a^.pri := nil;
    agregarLista(a^.pri, c2);
    a^.hi := nil;
    a^.hd := nil;
  end
  else
   if(c.cod = a^.cod) then
    agregarLista(a^.pri, c2)
   else if(c.cod > a^.cod) then
	 agregarArbol(a^.hd, c, c2)
	else
	 agregarArbol(a^.hi, c, c2);
 end;

var
 c : compras;
 c2 : compras2;
begin
 randomize;
 leerCompras(c);
 while(c.cantProductos <> 0) do begin
  c2.dia := c.dia;
  c2.cantProductos := c.cantProductos;
  c2.monto := c.monto;
  
  agregarArbol(a, c, c2);
  leerCompras(c);
 end; 
end;

procedure imprimirCompras(a : arbol; var total : Lista);

 procedure agregarNuevaLista(elem : compras2; var l : Lista);
 var
  aux : Lista;
 begin
  new(aux);
  aux^.elem := elem;
  aux^.sig := l;
  l := aux;
 end;

 procedure recorrerLista(pri : Lista; var l : Lista);
 begin
  while(pri <> nil) do begin
   agregarNuevaLista(pri^.elem, l);
   pri := pri^.sig;
  end;
 end;

 function buscarCompras(a : arbol; cod : integer) : Lista;
 var
  l : Lista;
 begin
  l := nil;
  if(a = nil) then
   buscarCompras := nil
  else
   if(a^.cod = cod) then begin
    recorrerLista(a^.pri, l);
    buscarCompras := l;
   end
   else
    if cod < a^.cod then
     buscarCompras := buscarCompras(a^.hi, cod)
    else
     buscarCompras := buscarCompras(a^.hd, cod);
 end;
 
var
 cod : integer;
 aux : Lista;
begin
 writeln('ingrese un nmero de cliente');
 readln(cod);
 
 total := buscarCompras(a, cod);
 
 if(total = nil) then
  writeln('no se encontro el codigo')
 else begin
  aux := total;
  while(aux <> nil) do begin
   writeln('dia ',aux^.elem.dia);
   writeln('cantidad de productos: ',aux^.elem.cantProductos);
   writeln('monto: ', aux^.elem.monto);
  
   aux := aux^.sig;
  end;
 end;
end;

procedure imprimirMontoTotal(a : arbol; total : Lista);

 procedure buscarMax(total : Lista; max : real; var montoTotal : real);
 begin
   if(total <> nil) then begin
    if(total^.elem.cantProductos > max) then begin
     max := total^.elem.cantProductos;
     montoTotal := max * total^.elem.monto;
    end;
    buscarMax(total^.sig, max, montoTotal);
   end;
 end; 

var
 max : real;
 montoTotal : real;
begin
 max := -9999;
 montoTotal := 0;
 buscarMax(total, max, montoTotal);
 
 writeln('el monto total del elemento con mas objetos es de: ', montoTotal);
end;



var
 a : arbol;
 total : Lista;
begin
 armarArbol(a); {a}
 imprimirCompras(a, total); {b}
 imprimirMontoTotal(a, total); {c}
end.
