program parcial2;
type
 paquetes = record
	cod : integer;
	dniEmisor : integer;
	dniReceptor : integer;
	cantObjetos : integer;
	peso : real;
 end;
 
 arbol = ^nodoArbol;
 
 nodoArbol = record
	elem : paquetes;
	hi : arbol;
	hd : arbol;
 end;
 
 Lista = ^nodoLista;
 
 nodoLista = record
	elem : paquetes;
	sig : Lista;
 end;
 
procedure armarArbol(var a : arbol);

 procedure leerPaquetes(var p : paquetes);
 begin
  writeln('ingrese el codigo del paquete');
  readln(p.cod);
  
  if(p.cod <> 0) then begin
   writeln('ingrese el dni del emisor');
   readln(p.dniEmisor);
   writeln('ingrese el dni del receptor');
   readln(p.dniReceptor);
   writeln('ingrese la cantidad de objetos');
   readln(p.cantObjetos);
   writeln('ingrese el peso del paquete');
   readln(p.peso);
  end;
 end;
 
 procedure agregarArbol(var a : arbol; p : paquetes);
 begin
  if(a = nil) then begin
   new(a);
   a^.elem := p;
   a^.hd := nil;
   a^.hi := nil;
  end
  else begin
   if(p.peso < a^.elem.peso) then
    agregarArbol(a^.hi, p)
   else
    agregarArbol(a^.hd, p);
  end;
 end;

var
 p : paquetes;
begin
 a := nil;
 writeln('armado de arbol, ingrese 0 para terminar');
 leerPaquetes(p);
 while (p.cod <> 0) do begin
  agregarArbol(a, p);
  leerPaquetes(p);
 end;
end;
 
procedure armarLista(a : arbol; var pri : Lista);

 procedure agregarLista(dato : paquetes; var pri : Lista);
 var
  aux : Lista;
 begin
   new(aux);
   aux^.elem := dato;
   aux^.sig := pri;
   pri := aux;
 end;
 
 procedure recorrerArbol(a : arbol; valor1, valor2 : real; var pri : Lista);
 begin
  if(a <> nil) then begin
   if(a^.elem.peso >= valor1) and (a^.elem.peso <= valor2) then
    agregarLista(a^.elem, pri);	
   recorrerArbol(a^.hi, valor1, valor2, pri);
   recorrerArbol(a^.hd, valor1, valor2, pri);
  end;
 end;

 procedure mostrarLista(pri : Lista);
 begin
  while(pri <> nil) do begin
   writeln('imprimir Lista');
   writeln(pri^.elem.cod);
   writeln(pri^.elem.dniEmisor);
   writeln(pri^.elem.dniReceptor);
   writeln(pri^.elem.cantObjetos);
   writeln(pri^.elem.peso);
   writeln();
   
   pri := pri^.sig;
  end;
 end;

var
 valor1, valor2 : real;
begin
 pri := nil;
 writeln('ingrese un primer valor');
 readln(valor1);
 writeln('ingrese un segundo valor');
 readln(valor2);
 
 recorrerArbol(a, valor1, valor2, pri);
 
 mostrarLista(pri);
end;
 
procedure calcularPaqueteMayor(a : arbol);

 procedure calcularMaximo(a : arbol; var max : integer; var paqueteMayor : paquetes);
 begin
  if(a <> nil) then begin
   if(a^.elem.cantObjetos > max) then begin
    max := a^.elem.cantObjetos;
    paqueteMayor := a^.elem;
   end;
   calcularMaximo(a^.hi, max, paqueteMayor);
   calcularMaximo(a^.hd, max, paqueteMayor);
  end;
 end;

 procedure informarPaqueteMayor(p : paquetes);
 begin
  writeln('el codigo del paquete mayor es de: ', p.cod);
  writeln('el dni del emisor del paquete mayor es de: ', p.dniEmisor);
  writeln('el dni del receptor del paquete mayor es de: ', p.dniReceptor);
  writeln('la cantidadde objetos del paquete mayor es de: ', p.cantObjetos);
  writeln('	el peso del paquete mayor es de: ', p.peso);
 end;

var
 max : integer;
 paqueteMayor : paquetes;
begin
 max := -9999;
 calcularMaximo(a, max, paqueteMayor);
 informarPaqueteMayor(paqueteMayor);
end;
 
var
 a : arbol;
 pri : Lista;
begin
 armarArbol(a); {a}
 armarLista(a, pri); {b}
 calcularPaqueteMayor(a); {c}
end.
