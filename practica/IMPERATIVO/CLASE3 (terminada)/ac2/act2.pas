	program actividad2;
	type
	 ventas = record
		codigo_producto : integer;
		fecha : integer;
		unidades_vendidas : integer;
	 end;
	 
	 arbol = ^nodoArbol;
	 
	 nodoArbol = record
		elem : ventas;
		hi : arbol;
		hd : arbol;
	 end;
	  
	  productos = record
		codigo : integer;
		total : integer;
	  end;
	  
	 arbol2 = ^nodoArbol2;
	 
	 nodoArbol2 = record
		elem : productos;
		hi : arbol2;
		hd : arbol2;
	 end;
	 
	 Lista = ^nodoLista;
	 
	 nodoLista = record
		elem : ventas;
		sig : Lista
	 end;
	 
	 arbol3 = ^nodoArbol3;
	 
	 nodoArbol3 = record
		cod : integer;
		pri : Lista;
		hi : arbol3;
		hd : arbol3;
	 end;

	 
	procedure leerVentas(var v : ventas);
	var
	 ale : integer;
	begin
	 ale := random(999);
	 v.codigo_producto := ale;
	 ale := random(31) + 1;
	 v.fecha := ale;
	 ale := random(999);
	 v.unidades_vendidas := ale;
	end;
	 
	procedure agregarArbol1(var a : arbol;v : ventas);
	var
	 aux : arbol;
	begin
	 if(a = nil) then begin
	  new(aux); 
	  aux^.elem := v;
	  aux^.hi := nil;
	  aux^.hd := nil;
	  a := aux;
	 end
	 else begin
	  if(a^.elem.codigo_producto > v.codigo_producto) then
	   agregarArbol1(a^.hi, v)
	  else
	   agregarArbol1(a^.hd, v);
	 end;
	end;

	procedure agregarArbol2(var a : arbol2; p : productos);
	var
	 aux : arbol2;
	begin
	 if(a = nil) then begin
	  new(aux); 
	  aux^.elem := p;
	  aux^.hi := nil;
	  aux^.hd := nil;
	  a := aux;
	 end
	 else begin
	  if(a^.elem.codigo > p.codigo) then
	   agregarArbol2(a^.hi, p)
	  else if (a^.elem.codigo = p.codigo) then
	   a^.elem.total := a^.elem.total + p.total
	   else
		agregarArbol2(a^.hd, p);
	 end;
	end;
	 
	procedure agregarAdelante(var l : Lista; v : ventas)
	var
	 aux: Lista;
	begin
	 new(aux);
	 aux^.elem := v;
	 aux^.sig := l;
	 l := aux;
	end;
	 
	procedure agregarArbol3(var a : arbol3; v : ventas);
	var
	 aux : arbol3;
	 nodo : Lista;
	begin
	 if(a = nil) then begin
	  new(aux);
	  aux^.cod := v.codigo_producto;
	  aux^.pri:= nil;
	  agregarAdelante(a^.pri, v)  

	 
	  aux^.hd := nil;
	  aux^.hi := nil;
	  a := aux;

	  end
	 else begin
	  if(v.codigo_producto > a^.cod) then 
	   agregarArbol3(a^.hd, v)
	  else if(v.codigo_producto < a^.cod) then
	   agregarArbol3(a^.hi, v)
	   else begin
	   agregarAdelante(a^.pri, v);
	   end;
	 end;
	end;
	 
	procedure armarArboles(var a : arbol; var a2 : arbol2; var a3 : arbol3);
	var
	 v : ventas;
	 p : productos;
	begin
	 leerVentas(v);
	 while(v.codigo_producto <> 0) do begin
	  p.codigo := v.codigo_producto;
	  p.total := v.unidades_vendidas;
	  agregarArbol1(a, v);
	  agregarArbol2(a2, p);
	  agregarArbol3(a3, v);
	  leerVentas(v);
	 end;
	end;
	 
	function cantidadProductosVendidos(a : arbol; fecha : integer) : integer;
	begin
	 if(a = nil) then
	  cantidadProductosVendidos := 0
	 else 
	  if(a^.elem.fecha = fecha) then begin
	   cantidadProductosVendidos := a^.elem.unidades_vendidas+ cantidadProductosVendidos(a^.hd, fecha)+  cantidadProductosVendidos(a^.hi, fecha);
	  ends
	  else
		 cantidadProductosVendidos := cantidadProductosVendidos(a^.hd, fecha)+  cantidadProductosVendidos(a^.hi, fecha);
	  end;
	end;
	 
	procedure calcularMaximo(a2 : Arbol2; var max : integer; var codMax : integer);
	begin
	 if(a2 <> nil) then begin
	  if(a2^.total > max) then begin
	   codMax := a2^.elem.cod;
	   max := a2^.elem.total;
	  end;
	  calcularMaximo(a2^.hd; max; codMax);
	  calcularMaximo(a2^.hi; max; codMax);
	 end;
	end;
	 
	procedure calcularMayorCantidadVentas(a3 : arbol3; var cantMax, codMax : integer);
	var
	 aux : Lista;
	 cont : integer;
	begin
	 if(a3 <> nil) then begin
	  cont := 0;
	  aux = a3^.pri;
	  while(aux <> nil) do begin
	   cont := cont + 1;
	  end;
	  if(cont > cantMax) then begin
	   cantMax := cont;
	   codMax := a3^.cod;
	  end;
	  calcularMayorCantidadVentas(a3^.hd, cantMax, codMax);
	  calcularMayorCantidadVentas(a3^.hi, cantMax, codMax);
	 end;
	end;
	 
	var
	 a : arbol;
	 a2 : arbol2;
	 a3 : arbol3;
	 fecha : integer;
	 totalProductos : integer;
	 max : integer;
	 codMax : integer;
	 cantMax : integer;
	 codMaxVenta: integer;
	begin
	 randomize();
	 a := nil;
	 a2 := nil;
	 a3 := nil;
	 armarArboles(a, a2, a3); {a}
	 
	 writeln('ingrese una fecha');
	 readln(fecha);
	 
	 totalProductos := cantidadProductosVendidos(a, fecha); {b}
	 writeln('la cantidad total de productos vendidos en la fecha ingresada es de : ', totalProductos);
	 
	 max := -999
	 calcularMaximo(a2, max,codMax); {c}
	 writeln('el codigo con mayor cantidad de productos vendidos es: ', codMax);
	 
	 cantMax := -999;
	 calcularMayorCantidadVentas(a3, cantMax, codMaxVenta);  {d}
	 writeln('el codigo de roducto con mayor cantidad de ventas es: ', codMax)
	end.

