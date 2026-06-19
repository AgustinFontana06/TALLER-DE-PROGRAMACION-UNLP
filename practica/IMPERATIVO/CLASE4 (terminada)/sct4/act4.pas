program act4;
type
 prestamos = record
	ISBN : integer;
	numSocio : integer;
	diaymes : string;
	cantDias : integer;
 end;
 
 prestamos2 = record
	ISBN : integer;
	totalPrestacioes : integer;
 end;
 
 arbol = ^nodoArbol;
 
 nodoArbol = record
	elem : prestamos;
	hi : arbol;
	hd : arbol;
 end;
 
 Lista = ^nodoLista;
 
 nodoLista = record
	elem : prestamos;
	sig : Lista;
 end;
 
 arbol2 = ^nodoArbol2;
 
 nodoArbol2 = record
    ISBN : integer;
	pri : Lista;
	hi : arbol2;
	hd : arbol2;
 end;
 
 Lista2 = ^nodoLista2;
 
 nodoLista2 = record
	elem : prestamos2;
	sig : Lista2;
 end;
 
procedure armarArboles(var a : arbol; var a2 : arbol2);

 procedure leerPrestamos(var p : prestamos);
 begin
  writeln('ingrese el ISBN');
  readln(p.ISBN);
  if(p.ISBN <> 0) then begin
   writeln('ingrese el numero de socio');
   readln(p.numSocio);
   writeln('ingrese el dia y el mes del prestamos');
   readln(p.diaymes);
   writeln('ingrese la cantidad de dias del prestamo');
   readln(p.cantDias);
  end;
 end;
 
 procedure armarArbol1(var a : arbol; p : prestamos);
 begin
  if(a = nil) then begin
   new(a);
   a^.elem := p;
   a^.hi := nil;
   a^.hd := nil;
  end
  else if(p.ISBN >= a^.elem.ISBN) then
	armarArbol(a^.hd, p)
   else
    armarArbol(a^.hi, p);
 end;
 
 procedure agregarLista(var nue : Lista; p : prestamos);
 var
  aux : Lista;
 begin
  new(aux);
  aux^.pri := p;
  aux^.sig := nue;
  nue := aux;
 end;
 
 procedure armarArbol2(var a2 : arbol2; p : prestamos);
 begin
  if(a2 = nil) then begin
   new(a2);
   a2^.ISBN := p.ISBN;
   a2^.pri := nil;
   agregarLista(a2^.pri, p);
   a2^.hi := nil;
   a2^.hd := nil;
  end
  else if(p.ISBN > a2^.ISBN) then 
   armarArbol2(a2^.hd, p)
  else if(p.ISBN < a2^.ISBN) then
    armarArbol2(a2^.hi, p)
  else
   agregarLista(a2^.pri, p);
 end;

var
 p : prestamos;
begin
 leerPrestamos(p);
 while(p.ISBN <> 0) do begin
  armarArbol1(a, p);
  armarArbol2(a2, p);
  leerPrestamos(p);
 end;
end;
 
procedure ImprimirIsbnMasGrande(a : arbol);

 procedure calcularIsbnMayor(a : arbol; var max : integer);
 begin
  if(a^.hd <> nil) then begin
   max := a^.elem.ISBN;
   calcularIsbnMayor(a^.hd, max);
  end;
 end;

var
 max : integer;
begin
 calcularIsbnMayor(a, max);
 writeln('el isbn mas grande es: ', max);
end;
 
procedure imprimirIsbnMasPequeño(a2 : arbol2);

 procedure calcularIsbnMenor(a2 : arbol2; var min : integer);
 begin
  if(a2^.hi <> nil) then begin
   min := a2^.ISBN;
   calcularIsbnMenor(a2^.hi, min);
  end;
 end;
 
var
 min : integer;
begin
 calcularIsbnMenor(a2, min);
 writeln('el isbn mas pequeño es: ', min);
end; 
 
procedure imprimirCantidadSocios(a : arbol);

 procedure calcularCantidadSocios(a : arbol; socio : integer; var c : integer);
 begin
  if(a <> nil) then begin
   if(a^.elem.numSocio = socio) then
    c := c + 1;
   calcularCantidadSocios(a^.hi, socio, c);
   calcularCantidadSocios(a^.hd, socio, c);
  end
 end;

var
 socio : integer;
 c : integer;
begin
 writeln('ingrese unnumero de socio');
 readln(socio);
 c := 0;
 calcularCantidadSocios(a, socio, c);
 
 writeln('la cantidad de socios encontrados con ese numero es de ' c);
end;
 
procedure imprimirCantidadSocios(a2 : arbol2);

 procedure calcularCantidadSocios(a2 : arbol2; socio : integer; var c : integer);
 begin
  if(a2 <> nil) then begin
   while(a2^.elem <> nil) do begin
    if(a2^.pri.numSocio = socio) then
     c := c + 1;
    a2^.pri := a2^.sig;
   end;
   calcularCantidadSocios(a2^.hi, socio, c);
   calcularCantidadSocios(a2^.hi, socio, c)
  end;
 end;
 
var
 socio : integer;
 c : integer;
begin
 writeln('ingrese unnumero de socio');
 readln(socio);
 c := 0;
 calcularCantidadSocios(a2, socio, c);
 
 writeln('la cantidad de socios encontrados con ese numero es de ' c);
end;
 
procedure imprimirCantidadPrestamosRango(a : arbol);

 function calcularPrestamos(a : arbol, valor1, valor2 : integer) : integer;
 begin
  if(a = nil) then
   calcularPrestamos := 0;
  else begin
   if(a^.elem.ISBN > valor1) and (a^.elem.ISBN < valor2) then 
    calcularPrestamos := 1;
   calcularPrestamos := calcularPrestamos(a^.hi, valor1, valor2) + calcularPrestamos(a^.hd, valor1, valor2);
  end;
 end;

var
 valor1, valor2 : integer;
 total : integer;
begin
 writeln('ingrese un valor');
 readln(valor1);
 writeln('ingrese otro valor');
 readln(valor2);
 
 total := calcularRangoPrestamos(a, valor1, valor2);
 writeln('la cantidad total de prestamos realizados comprendidos entre esos 2 valores es de: ', total);
end;
 
procedure imprimirCantidadPrestamosRango2(a2 : arbol2);

 function calcularRangoPrestamos(a2 : arbol2; valor1, valor2 : integer) : integer
 begin
  if(a2 = nil) then
   calcularRangoPrestamos := 0;
  else begin
   while(a2^.pri <> nil) do begin
    if(a2^.pri.elem.ISBN < valor2) and (a2^.pri.elem.ISBN > valor1) then
     calcularRangoPrestamos := 1;
    a2^.pri := a2^.pri.sig;
   end;
   calcularPrestamos := calcularPrestamos(a2^.hi, valor1, valor2) + calcularPrestamos(a2^.hd, valor1, valor2);
  end;
 end;

var
 valor1, valor2 : integer;
 total : integer;
begin
 writeln('ingrese un valor');
 readln(valor1);
 writeln('ingrese otro valor');
 readln(valor2);
 
 total := calcularRangoPrestamos(a2, valor1, valor2);
 writeln('la cantidad de prestamos entre esos valores es de: ', total);
end;
 
procedure nuevaEstructura(a : arbol; var l2 : Lista2);

 procedure agregarLista(isbn : integer, var l2, ult : Lista2);
 var 
  nuevo : Lista2;
 begin
  if(l2 <> nil) and (ult <> nil) and (isbn = ult^.elem.ISBN) then begin
	ult^.elem.total= ult^.elem.total + 1;
  else begin
   new(nuevo);
   nuevo^.elem.isbn := isbn;
   nuevo^.elem.totalPrestaciones := 1;
  end;
  
  if(l2 = nil) then
   l2 := nuevo;
  else
   nuevo^.sig := ult;
  ult := nuevo;
 end;

 procedure recorrerArbol(a : arbol; var l2 : Lista2);
 var
  ult : Lista2;
 begin
  if(a <> nil) then begin
   recorrerArbol(a^.hi, l2);
   agregarLista(a^.elem.ISBN, l2, ult);
   recorrerArbol(a^.hd, l2);
  end;
 end;

begin 
  l2 := nil;
  recorrerArbol(a, l2);
end;

procedure nuevaEstructura2(a2 : arbol2; var l3 : Lista2);

 procedure agregarLista(isbn : integer, var l2, ult : Lista2);
 var 
  nuevo : Lista2;
 begin
  if(l2 <> nil) and (ult <> nil) and (isbn = ult^.elem.ISBN) then begin
	ult^.elem.totalPrestaciones := ult^.elem.totalPrestaciones + 1;
  else begin
   new(nuevo);
   nuevo^.elem.isbn := isbn;
   nuevo^.elem.totalPrestaciones := 1;
  end;
  
  if(l2 = nil) then
   l2 := nuevo;
  else
   nuevo^.sig := ult;
  ult := nuevo;
 end;

 procedure recorrerArbol(a2 : arbol2, var l3 : Lista2)
 var
  ult : Lista2;
 begin
  if(a2 <> nil) then begin
   while(a2^.pri <> nil) do begin
    recorrerArbol(a2^.hi, l3);
    agregarLista(a2^.elem.ISBN, l3, ult);
    recorrerArbol(a2^.hd, l3);
    a2^.pri := a2^.pri.sig;
   end;
  end;
 end;
 
begin
 l3 := nil;
 recorrerArbol(a2, l3);
end;
 
procedure imprimirNuevaEstructura(l3 :Lista2);
begin
 while(l3 <> nil) do begin
  writeln(l3^.elem.ISBN);
  writeln(l3^.elem.totalPrestaciones);
  l3 := l3^.sig;
 end;
end;
 
var
 a : arbol;
 a2 : arbol2; 
 l2, l3 : Lista2;
begin
 a := nil;
 a2 := nil;
 armarArboles(a, a2); {a}
 imprimirIsbnMasGrande(a); {b}
 imprimirIsbnMasPequeño(a2); {c}
 imprimirCantidadSocios(a); {d}
 imprimirCantidadSocios2(a2); {e}
 nuevaEstructura(a, l2); {f}
 nuevaEstructura2(a2, l3); {g}
 imprimirNuevaEstructura(l3); {h}
 imprimirCantidadPrestamosRango(a); {i}
 imprimirCantidadPrestamosRango2(a2); {j}
end.
