program parcial1;

type 
  subGenero = 1..7;
  
  libro = record
    isbn : integer;
    codAutor : integer;
    genero : subGenero;
  end;

  Generos = record
    CodGenero: integer;
    CantLibros : integer;
  end;

  vectorGenero = array[1..7] of Generos;

  autor = record
    Cod : integer;
    CantLibros: integer;
  end;

  arbol = ^nodoArbol;

  nodoArbol = record
    elem : autor;
    hi : arbol;
    hd : arbol;
  end;

var 
  v: array [1..7] of string = 
     ('literario', 'filosofia', 'arte', 'biologia', 'computacion', 'medicina', 'ingenieria');

procedure InicializarVector(var vG : vectorGenero);
var
  i : integer;
begin
  for i:=1 to 7 do begin
    vG[i].CodGenero := i;
    vG[i].CantLibros := 0;
  end;
end;

procedure agregarArbol(var a : arbol; l : libro);
begin
  if(a = nil) then begin
    new(a);
    a^.elem.Cod := l.codAutor;
    a^.elem.CantLibros := 1;
    a^.hi := nil;
    a^.hd := nil;
  end
  else begin
    if(a^.elem.Cod = l.codAutor) then
      a^.elem.CantLibros := a^.elem.CantLibros + 1
    else if (l.codAutor < a^.elem.Cod) then
      agregarArbol(a^.hi, l)
    else
      agregarArbol(a^.hd, l);
  end;
end;

procedure agregarVector(var vG : vectorGenero; l : libro);
begin
  vG[l.genero].CantLibros := vG[l.genero].CantLibros + 1;
end;

procedure leerLibro (var l : libro);
begin
  l.isbn := Random(1000);
  if (l.isbn <> 0) then begin
    l.codAutor := Random(300) + 100;
    l.genero := Random(7) + 1;
  end;
end;

procedure armarEstructuras(var a : arbol; var vG : vectorGenero);
var
  l : libro;
begin
  leerLibro(l);
  while(l.isbn <> 0) do begin
    agregarArbol(a, l);
    agregarVector(vG, l);
    leerLibro(l);
  end;
end;

procedure contarDimLogicaVector(vG : vectorGenero; var dimL : integer );
var
  i : integer;
begin
  for i:=1 to 7 do begin
    if(vG[i].CantLibros <> 0) then
      dimL := dimL + 1;
  end;
end;

procedure OrdenarVector(var vG : vectorGenero; vector : array of string; var nombre : string; dimL : integer);
var
  i, j, pos : integer;
  item : Generos;
begin
  for i := 1 to dimL-1 do begin
    pos := i;
    for j := i+1 to dimL do begin
      if(vG[j].CantLibros > vG[pos].CantLibros) then
        pos := j;
    end;

    item := vG[pos];
    vG[pos] := vG[i];
    vG[i] := item;
  end;

  nombre := vector[vG[1].CodGenero];
end;

function totalLibros(a : arbol; valor1, valor2 : integer): integer;
begin
  if(a = nil) then
    totalLibros := 0
  else begin
    if(a^.elem.Cod >= valor1) and (a^.elem.Cod <= valor2) then
      totalLibros := a^.elem.CantLibros
    else
      totalLibros := 0;
    totalLibros := totalLibros + totalLibros(a^.hi, valor1, valor2) + totalLibros(a^.hd, valor1, valor2);
  end;
end;

procedure contarTotalLibros(a : arbol);
var
  valor1, valor2 : integer;
  total : integer;
begin
  writeln('Ingrese un valor');
  readln(valor1);
  writeln('Ingrese otro valor');
  readln(valor2);

  total := totalLibros(a, valor1, valor2);
  writeln('La cantidad total de libros comprendidos en esos codigos es de: ', total);
end;

var
  a : arbol;
  vG : vectorGenero;
  nombre : string;
  dimL : integer;
begin
  randomize;
  a := nil;
  dimL := 0;
  InicializarVector(vG);
  armarEstructuras(a, vG); {a}
  contarDimLogicaVector(vG, dimL); {b}
  
  if(dimL<> 0) then begin
    OrdenarVector(vG, v, nombre, dimL); {c}
    writeln('El nombre de genero con mayor cantidad de libros es: ', nombre);
  end
  else
    writeln('Vector vacio');
  
  contarTotalLibros(a); {d}
end.
