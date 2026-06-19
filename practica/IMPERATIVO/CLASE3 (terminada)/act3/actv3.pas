program act3;
type
 Finales = record
	codMateria : integer;
	fecha : integer;
	nota : real;
 end;
 
 Lista = ^nodolista;
 
 nodoLista = record
	elem : Finales;
	sig : Lista;
 end;
 
 Alumnos = record;
	legajo : integer;
	finales : Lista;
 end;
 
 Arbol = ^nodoArbol;
 
 nodoArbol = record
	elem : Alumnos;
	hi : Arbol;
	hd : Arbol;
 end;

 aprobados = record
	legajo : integer;
	promedio : real;
 end;

 Lista2 := ^nodoLista2;
 
 nodoLista2 = record
	elem : aprobados
	sig : Lista2
 end;

procedure leerRegistro(var legajo : integer; var f : Finales);
begin
 writeln('ingrese el legajo');
 readln(legajo);
 if(legajo <> 0) then begin
  writeln('ingrese el codigo de la materia');
  readln(f.codMateria);
  writeln('ingrese la fecha');
  readln(f.fecha);
  writeln('ingrese la nota');
  readln(f.nota);
 end;
end;

procedure agregarAdelante(var a : Arbol, f : finales);
var
 aux : Arbol;
begin
 new(aux);
 aux^.elem := f;
 aux^.sig := a;
 a := aux;
end,

procedure agregarArbol(var a : arbol; legajo : integer; f : Finales);
var
 auxArbol : arbol;
 auxLista : Lista;
begin
 if(a = nil) then begin
  new(auxArbol);
  auxArbol^.elem.legajo := legajo;
  auxArbol^.elem.finales := nil;
  auxArbol^.hi := nil;
  auxArbol^.hd := nil;
  
  agregarAdelante(auxArbol^.elem.finales, f)
  
  a := auxArbol;
 end;
 else begin
  if(a^.elem.legajo < alu.legajo) then
   agregarArbol(a^.hd, legajo, f);
  else if(a^.elem.legajo > alu.legajo) then
   agregarArbol(a^.hi, legajo, f);
   else begin
    agregarAdelante(a^.elem.finales, f);
   end;
 end;
end;

procedure armarArbol(var a : Arbol);
var
 legajo : integer;
 f: Finales;
begin
 leerRegistro(legajo, f);
 while(legajo <> 0) do begin
  agregarArbol(a, legajo, f);
  leerRegistro(legajo, f);
 end;
end; 

function esImpar(leg : integer) : boolean
begin
 leg := leg MOD 2
 if(leg <> 2) then
  esImpar := true;
 else
  esImpar := false;
end;

procedure calcularAlmunosImpares(a : Arbol; var cant : integer);
begin
 if(a <> nil) then begin
  if(esImpar(a^.elem.legajo)) then
   cant := cant + 1;
  calcularAlmunosImpares(a^.hi, cant);
  calcularAlmunosImpares(a^.hd, cant);
 end;
end;

procedure informar(a : Arbol);
var
 L : Lista;
 cant : integer;
begin
 if(a <> nil) then begin
  cant := 0;
  L := a^.elem.finales;
  while(L <> nil) do begin
   if(L^.elem.nota >= 4) then
    cant := cant + 1;
    L := L^.sig;
  end;
  
  writeln('cantidad de finales aprobados: ', cant)
  informar(a^.hd, cant);
  informar(a^.hi, cant);
 end;
end:

procedure agregarPromedio(var L: Lista2; aprobado: aprobados);
var
  aux: Lista2;
begin
  new(aux);
  aux^.elem := aprobado;
  aux^.sig := L;
  L := aux;
end;


procedure calcularPromedios(a : Arbol; valor : real; var ListaPromedios : Lista2)
var
 nue : Lista;
 total : real;
 promedio : real
 c : integer
 aprobado : aprobados;
begin
 if(a <> nil) then begin
  c := 0;
  total := 0;
  while(nue <> nil) do begin
   total := total + nue^.elem.nota
   c := c + 1;
   nue := nue^.sig;
  end;
  promedio := total/c;
  if(promedio > valor) then begin
   aprobado.legajo := a^.elem.legajo;
   aprobado.promedio := promedio;
   agregarPromedio(ListaPromedios; aprobado);
  end
  calcularPromedios(a^.hi, valor, ListaPromedios);
  calcularPromedios(a^.hd, valor, ListaPromedios);
 end;
end;

var
 a : arbol;
 cant : integer;
 valor : real;
 listaPromedios : Lista2;
begin
 a := nil;
 armarArbol(a); {a}
 
 cant := 0;
 calcularAlumnosImpares(a, cant); {b}
 writeln('Cantidad de alumnos con legajo impar: ', cant);
 
 informar(a); {c}
 
 writeln('ingrese un valor');
 readln(valor);
 ListaPromedios = nil;
 calcularPromedios(a, valor, ListaPromedios); {d}
 
 while(ListaPromedios <> nil) do begin
  writeln(ListaPromedios^.elem.legajo);
  writeln(ListaPromedios^.elem.promedio);
  ListaPromedios := ListaPromedios^.sig;
 end;
end;
