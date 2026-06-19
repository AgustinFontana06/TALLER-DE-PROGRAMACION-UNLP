program Fontana;
type
 prestamos = record	
	nro : integer;
	isbn : integer;
	codSocio : integer;
 end;
 
 arbol = ^nodoArbol;
 
 nodoArbol = record
	elem : prestamos;
	hi, hd: arbol;
 end;
 
 socios = record
	codSocio : integer;
	cant : integer;
 end;
 
 Lista = ^nodoLista;
 
 nodoLista = record
	elem : socios;
	sig : Lista;
 end;

procedure armarEstructuras(var a : arbol; var pri : Lista);

 procedure leerPrestamos(var p : prestamos);
 begin
  writeln('prestamo leido');
  readln(p.codSocio);
  writeln('codigo de socio: ', p.codSocio);
  if(p.codSocio <> 0) then begin
   p.isbn := Random(50);
   writeln('isbn: ', p.isbn);
   p.nro := Random(50);
   writeln('numeo de prestamo: ', p.nro);
  end;
 end;

 procedure agregarArbol(var a : arbol; p : prestamos);
 begin
  if(a = nil) then begin
   new(a);
   a^.elem := p;
   a^.hi := nil;
   a^.hd := nil;
  end
  else begin
   if(p.isbn >= a^.elem.isbn) then
    agregarArbol(a^.hd, p)
   else
    agregarArbol(a^.hi, p);
  end;
 end;

 procedure agregarLista(var pri : Lista; codigo : integer);
 var
  aux : Lista;
 begin
  if(pri = nil) then begin
   new(aux);
   aux^.elem.codSocio := codigo;
   aux^.elem.cant := 1;
   aux^.sig := pri;
   pri := aux;
  end
  else begin
   if(codigo = pri^.elem.codSocio) then
    pri^.elem.cant := pri^.elem.cant + 1
   else
    agregarLista(pri^.sig, codigo);
  end;
 end;

 procedure imprimirLista(pri : Lista);
 begin
  writeln('lista: ');
  while(pri <> nil) do begin
   writeln('codigo de socio: ' , pri^.elem.codSocio);
   writeln('cantidad de prestamos:' , pri^.elem.cant);
   pri := pri^.sig;
  end;
 end;

var
 p : prestamos;
 actual : integer;
begin
 a := nil;
 pri := nil;
 
 leerPrestamos(p);
 while(p.codSocio <> 0) do begin
  actual := p.codSocio;
  while(actual = p.codSocio) do begin
   agregarArbol(a, p);
   agregarLista(pri, p.codSocio);
   leerPrestamos(p);
  end;
 end;
 
 imprimirLista(pri);
end;
 
procedure retornarCantPrestamos(a : arbol);

 function buscarCantTotal(a : arbol; isbn : integer) : integer;
 begin
  if(a = nil) then
   buscarCantTotal := 0
  else begin
   if(a^.elem.isbn = isbn) then
    buscarCantTotal := 1 + buscarCantTotal(a^.hd, isbn) + buscarCantTotal(a^.hi, isbn)
   else if(isbn > a^.elem.isbn) then
    buscarCantTotal := buscarCantTotal(a^.hd, isbn)
   else
    buscarCantTotal := buscarCantTotal(a^.hi, isbn)
  end;
 end;

var
 isbn : integer;
 total : integer;
begin
 writeln('ingrese un isbn');
 readln(isbn);
 
 total := buscarCantTotal(a, isbn);
 writeln('la cantidad total de prestamos realizados al isbn ingresado es de:', total);
end;

procedure retornarSociosRango(pri : Lista);

 function buscarSocios(pri : Lista; valor : integer) : integer;
 begin
  if(pri = nil) then
   buscarSocios := 0
  else begin
   if(pri^.elem.cant > valor) then
    buscarSocios := 1 + buscarSocios(pri^.sig, valor)
   else
    buscarSocios := buscarSocios(pri^.sig, valor);
  end;
 end;

var
 valor : integer;
 total : integer;
begin
 writeln('ingrese un valor');
 readln(valor);
 
 total := buscarSocios(pri, valor);
 
 writeln('la cantidad de socios que su cantidad de prestamos supera el valor ingresado es de : ', total);
end;

var
 a : arbol;
 pri : Lista;
begin
 randomize;
 armarEstructuras(a, pri); {a}
 
 retornarCantPrestamos(a); {b}
 
 retornarSociosRango(pri); {c}
end.
