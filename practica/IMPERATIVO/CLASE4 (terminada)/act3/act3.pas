program act3;

type
 productos = record
	codP : integer;
	totalVendidos : integer;
	montoTotal : real;
 end;
 
 ventas = record
	codV : integer;
	codP : integer;
	unidadesVendidas : integer;
	precio : real;
 end;
 
 arbol = ^nodoArbol;
 
 nodoArbol = record
	elem : productos;
	hi : arbol;
	hd : arbol;
 end;

procedure armarArbol(var a : arbol);
 
 procedure leerVentas(var v : ventas);
 begin
  writeln('ingrese el codigo de venta');
  readln(v.codV);
  if(v.codV <> -1) then begin
   writeln('ingrese el codigo de producto');
   readln(v.codP);
   writeln('ingrese la cantidad de unidades vendidas');
   readln(v.unidadesVendidas);
   writeln('ingrese el precio unitario');
   readln(v.precio);
  end
 end;

 procedure sumarValores(var a : arbol; v : ventas);
 begin
  a^.elem.totalVendidos := a^.elem.totalVendidos + v.unidadesVendidas;
  a^.elem.montoTotal :=a^.elem.montoTotal + (v.unidadesVendidas * v.precio);
 end;

 procedure agregarVenta(var a : arbol; v : ventas);
 begin
  if(a = nil) then begin
   new(a);
   a^.elem.codP := v.codP;
   a^.elem.totalVendidos := v.unidadesVendidas;
   a^.elem.montoTotal := v.precio * v.unidadesVendidas;
   
   a^.hi := nil;
   a^.hd := nil;
  end
  else 
   if(a^.elem.codP = v.codP) then
    sumarValores(a, v)
   else if (a^.elem.codP > v.codP) then
    agregarVenta(a^.hi, v)
    else
     agregarVenta(a^.hd, v);
 end;

var
 v : ventas;
begin
 leerVentas(v);
 while(v.codV <> -1) do begin
  agregarVenta(a, v);
  leerVentas(v);
 end;
end;

procedure imprimirArbol(a : arbol);
begin 
 if(a <> nil) then begin
  imprimirArbol(a^.hi);
  writeln(a^.elem.codP);
  writeln(a^.elem.totalVendidos);
  writeln(a^.elem.montoTotal);
  imprimirArbol(a^.hd);
 end;
end;

procedure imprimirCodMax(a : arbol);

 procedure calcularCodMayor(a : arbol; var max, codMax : integer);
 begin
  if(a <> nil) then begin
   if(a^.elem.totalVendidos > max) then begin
    max := a^.elem.totalVendidos;
    codMax := a^.elem.codP;
   end;
   calcularCodMayor(a^.hi, max, codMax);
   calcularCodMayor(a^.hd, max, codMax);
  end;
 end;
 
var
 codMax, max : integer ;
begin
 max := -9999;
 calcularCodMayor(a, max, codMax);
 writeln('el codigo de producto con mayor cantidad de ventas es: ', codMax);
end;

procedure imprimirCantidadCod(a : arbol);

 function calcularCodigos(a : arbol; valor : integer) : integer;
 begin
  if(a <> nil) then begin
   if(a^.elem.codP < valor) then
    calcularCodigos := 1 + calcularCodigos(a^.hi, valor) + calcularCodigos(a^.hd, valor)
   else
    calcularCodigos := calcularCodigos(a^.hi, valor) + calcularCodigos(a^.hd, valor);
  end
  else
   calcularCodigos := 0;
 end;

var
 c : integer;
 valor : integer;
begin
 writeln('ingrese un valor');
 readln(valor);
 c := calcularCodigos(a, valor);
 writeln('la cantidad de codigos que son menores a ese valor es de: ', c);
end;

procedure imprimirMontoTotal(a : arbol);

 function calcularMontoTotal(a : arbol; valor1, valor2 : integer) : real;
 begin
  if(a <> nil) then begin
   if(a^.elem.codP > valor1) and (a^.elem.codP < valor2) then
    calcularMontoTotal := a^.elem.montoTotal + calcularMontoTotal(a^.hi, valor1, valor2) + calcularMontoTotal(a^.hd, valor1, valor2)
   else
    calcularMontoTotal := calcularMontoTotal(a^.hi, valor1, valor2) + calcularMontoTotal(a^.hd, valor1, valor2);
  end
  else
   calcularMontoTotal := 0;
 end;

var
 montoT : real;
 valor1, valor2 : integer;
begin
 writeln('ingrese un valor');
 readln(valor1);
 writeln('ingrese otro valor');
 readln(valor2);
 
 montoT := calcularMontoTotal(a, valor1, valor2);
 
 writeln('el monto total de los codigos que estan entre esos rangos es de: ', montoT);
end; 

var
 a : arbol;
begin
 a := nil;
 armarArbol(a); {a}
 writeln('arbol impreso: ');
 imprimirArbol(a); {b}
 imprimirCodMax(a); {c}
 imprimirCantidadCod(a); {d}
 imprimirMontoTotal(a); {e}
end.
