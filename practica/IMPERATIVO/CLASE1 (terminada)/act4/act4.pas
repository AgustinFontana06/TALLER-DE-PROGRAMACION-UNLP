	program act4;
	type
	 subrango = 1..8;
	 
	 productos = record
		codP :integer;
		codR : subrango;
		precio : real;
	 end;
	 
	 ListaP = ^nodo;
	 
	 nodo = record
		elem : productos;
		sig : ListaP;
	 end;
	 
	 vproductos = array[subrango] of ListaP;
	 
	 vrubro3 = array[1..30] of productos;
	 
	 
	procedure inicializar(var productos : vproductos);
	var
	 i : subrango;
	begin
	 for i :=1 to 8 do begin
	  productos[i] := nil;
	 end;
	end;
	 
	procedure leerProducto(var p : productos);
	begin
	 writeln('ingrese el precio, ingrese 0 para finalizar la carga');
	 writeln('precio:');
	 readln(p.precio);
	 if(p.precio <> 0) then begin
	  writeln('codigo de producto:');
	  readln(p.codP);
	  writeln('codigo de rubro:');
	  readln(p.codR);
	 end;
	end;

	procedure insertarOrdenado(var pri : ListaP; p : productos);
	var
	 nue, act, ant : ListaP;
	begin
	 new(nue);
	 nue^.elem := p;
	 act := pri;
	 ant := pri;
	 while(act <> nil) and (act^.elem.codP < p.codP) do begin
	  ant := act;
	  act := act^.sig
	 end;
	 
	 if(act = pri) then
	  pri := nue
	 else	
	  ant^.sig := nue;
	 nue^.sig := act;
	end;
	 
	procedure armarVector(var arregloProductos : vproductos);
	var
	 p : productos;
	begin
	 leerProducto(p);
	 while(p.precio <> 0) do begin
	  insertarOrdenado(arregloProductos[p.codR], p);
	  leerProducto(p);
	 end
	end;

	procedure mostrarCodigos(arregloProductos : vproductos);
	var
	 i : subrango;
	begin
	 for i:=1 to 8 do begin
	  while(arregloProductos[i] <> nil) do begin
	   writeln(arregloProductos[i]^.elem.codP);
	   arregloProductos[i] := arregloProductos[i]^.sig;
	  end;
	 end;
	end;
	 
	procedure almacenarRubro3(productos : ListaP; var rubro3 : vrubro3; var dimL : integer);
	var
	 i : integer;
	begin
	 i := 1;
	 while(i <= 30) and (productos <> nil) do begin
	  rubro3[i] := productos^.elem;
	  productos := productos^.sig;
	  i := i +1;
	  dimL := dimL + 1;
	 end;
	end;
	 
	procedure ordenarPrecio(var rubro3 : vrubro3; dimL : integer);
	var
	 i, j, pos : integer;
	 item : productos;
	begin
	 for i := 1 to dimL -1 do begin
	  pos := i;
	  for j := i+1 to dimL do 
	   if rubro3[j].precio < rubro3[pos].precio then
		pos := j;
	   
	  item := rubro3[pos];
	  rubro3[pos] := rubro3[i];
	  rubro3[i] := item;
	 end;
	end;
	 
	procedure mostrarPrecios(rubro3 : vrubro3; dimL : integer);
	var
	 i : integer;
	begin
	 writeln('los precios son:');
	 for i:=1 to dimL do
	  writeln(rubro3[i].precio);
	end;
	 
	function calcularPromedio(rubro3 : vrubro3; dimL : integer) : real;
	var
	 i : integer;
	 total : real;
	begin
	 total := 0;
	 for i:=1 to dimL do begin
	  total := total + rubro3[i].precio;
	 end;
	 
	 calcularPromedio := total / dimL;
	end;
	 
	var
	 arregloProductos : vproductos;
	 rubro3 : vrubro3;
	 dimL : integer;
	 promedio : real;
	begin
	 dimL := 0;
	 inicializar(arregloProductos);
	 armarVector(arregloProductos); {inciso a}
	 mostrarCodigos(arregloProductos); {inciso b}
	 almacenarRubro3(arregloProductos[3], rubro3, dimL); {inciso c}
	 ordenarPrecio(rubro3, dimL); {inciso d}
	 mostrarPrecios(rubro3, dimL);{inciso e}
	 promedio := calcularPromedio(rubro3, dimL); {inciso f}
	 writeln('el promedio de todos los precios del rubro 3 es de: ', promedio);
	end.
