program act_4;
type 
subGenero = 1..7;

 libros = record
 isbn : integer;
 codAutor : integer;
 genero : subGenero;
 end;
 
 autor = record
	codAutor : integer;
	cantLibros : integer;
 end;
 
 generos = record
	codGenero : string;
	cantLibros : integer;
 end;
 
 arbol = ^nodoArbol;
 
 nodoArbol = record
	elem : autor;
	hi, hd : arbol
 end;
 
 vector = array[1..7] of generos;
	
 
 v = array [1..7] of string;


procedure cargarVector(var nombres : v);
begin
 nombres[1] := 'literario';
 nombres[2] := 'filosofía'; 
 nombres[3] := 'arte';
 nombres[4] := 'biología';
 nombres[5] := 'computación';
 nombres[6] := 'medicina';
 nombres[7] := 'ingenieria'
end;


procedure armarEstructuras(var a : arbol; var vec : vector; nombres : v);

 procedure inicializarVector(var vec : vector; nombres : v);
 var
  i : integer;
 begin
  for i:=1 to 7 do begin
   vec[i].cantLibros := 0;
   vec[i].codGenero := nombres[i];
  end;
 end;
 
 procedure leerLibro (var l : libros);
 begin
  writeln('libro leido');
  l.isbn := Random(1000);
  if (l.isbn <> 0) then begin
   l.codAutor := Random(300) + 100;
   l.genero := Random(7) + 1;
  end;
 end;
 
 procedure armarArbol(var a : arbol; aut : integer);
 begin
  if(a = nil) then begin
   new(a);
   a^.elem.codAutor := aut;
   a^.elem.cantLibros := 1;
  end
  else
   if(aut = a^.elem.codAutor) then
    a^.elem.cantLibros := a^.elem.cantLibros + 1
   else if(aut > a^.elem.codAutor) then
     armarArbol(a^.hd, aut)
    else
      armarArbol(a^.hi, aut);
 end;
 
 procedure armarVector(var g : generos);
 begin
  g.cantLibros := g.cantLibros + 1;
 end;
 
var
 l : libros;
 aut : integer;
begin
 inicializarVector(vec, nombres);
 leerLibro(l);
 while(l.isbn <> 0) do begin
  aut := l.codAutor;
  armarArbol(a, aut);
  armarVector(vec[l.genero]);
  leerLibro(l);
 end;
end;

procedure modificarVector(var vec : vector; var nombre : string);

 procedure ordenarVector(var vec : vector);
 var
  i, j, pos : integer;
  item: generos;
 begin
  for i:=1 to 6 do begin
   pos := i;
   for j:= i + 1 to 7 do begin
    if(vec[j].cantLibros > vec[pos].cantLibros) then 
     pos := j;
    item := vec[pos];
    vec[pos] := vec[i];
    vec[i] := item;
   end;
  end;
 end; 
  
begin
 ordenarVector(vec);
 nombre := vec[1].codGenero;
end;

procedure buscarCodigosRango(a : arbol);
 
 function buscarCodigos(a : arbol; cod1, cod2 : integer) : integer;
 begin
  if(a = nil) then
   buscarCodigos := 0
  else
   if(a^.elem.codAutor >= cod1) and (a^.elem.codAutor <= cod2) then
    buscarCodigos := a^.elem.cantLibros + buscarCodigos(a^.hd, cod1, cod2) + buscarCodigos(a^.hi, cod1, cod2)
   else
    buscarCodigos := buscarCodigos(a^.hi, cod1, cod2) + buscarCodigos(a^.hd, cod1, cod2);
 end;
 
var
 cod1, cod2 : integer;
 total : integer;
begin
 writeln('ingrese un codigo');
 readln(cod1);
 writeln('ingrese otro codigo');
 readln(cod2);
 
 total := buscarCodigos(a, cod1, cod2);
 
 writeln('la cantidad total de libros comprendidos en ese rango de codigos es de: ', total);
end;

var
 a : arbol;
 vec : vector;
 nombres : v;
 nombre : string;
begin
 randomize;
 cargarVector(nombres);

 armarEstructuras(a, vec, nombres); {a}
 
 modificarVector(vec, nombre); {b}
 writeln('el nombre del genero con mas libros es: ', nombre); {b}
 
 buscarCodigosRango(a);
end.
