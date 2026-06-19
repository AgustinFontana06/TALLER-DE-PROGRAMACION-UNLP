program LibrosArbolListas;

type
  // === Datos base ===
  prestamo = record
    numSocio : integer;
    ISBN     : integer;
  end;

  libro = record
    ISBN  : integer;
    titulo: string;
    anio  : integer;
    codAutor : integer;
  end;

  // === Lista de préstamos (para cada ISBN en arbol2) ===
  Lista = ^nodoLista;
  nodoLista = record
    elem: prestamo;
    sig : Lista;
  end;

  // === Árbol 1: cada nodo es un préstamo ===
  arbol = ^nodoArbol;
  nodoArbol = record
    elem: prestamo;
    hi  : arbol;
    hd  : arbol;
  end;

  // === Árbol 2: cada nodo es un ISBN, con lista de préstamos ===
  arbol2 = ^nodoArbol2;
  nodoArbol2 = record
    ISBN: integer;
    hi, hd: arbol2;
    pri: Lista;
  end;

  // === Lista2: acumulación de ISBN y cantidad de préstamos ===
  datos2 = record
    ISBN: integer;
    totalPrestaciones: integer;
  end;

  Lista2 = ^nodoLista2;
  nodoLista2 = record
    elem: datos2;
    sig : Lista2;
  end;

// =====================
// Árbol 1
// =====================
procedure insertarArbol(var a: arbol; p: prestamo);
begin
  if (a = nil) then begin
    new(a);
    a^.elem := p;
    a^.hi := nil;
    a^.hd := nil;
  end
  else if (p.ISBN < a^.elem.ISBN) then
    insertarArbol(a^.hi, p)
  else
    insertarArbol(a^.hd, p);
end;

// =====================
// Árbol 2
// =====================
procedure insertarArbol2(var a2: arbol2; p: prestamo);
var
  aux: Lista;
begin
  if (a2 = nil) then begin
    new(a2);
    a2^.ISBN := p.ISBN;
    a2^.hi := nil;
    a2^.hd := nil;
    new(aux);
    aux^.elem := p;
    aux^.sig := nil;
    a2^.pri := aux;
  end
  else if (p.ISBN < a2^.ISBN) then
    insertarArbol2(a2^.hi, p)
  else if (p.ISBN > a2^.ISBN) then
    insertarArbol2(a2^.hd, p)
  else begin
    // mismo ISBN -> agregar a la lista
    new(aux);
    aux^.elem := p;
    aux^.sig := a2^.pri;
    a2^.pri := aux;
  end;
end;

// =====================
// Funciones varias
// =====================
function isbnMayor(a: arbol): integer;
begin
  if (a^.hd = nil) then
    isbnMayor := a^.elem.ISBN
  else
    isbnMayor := isbnMayor(a^.hd);
end;

function isbnMenor2(a2: arbol2): integer;
begin
  if (a2^.hi = nil) then
    isbnMenor2 := a2^.ISBN
  else
    isbnMenor2 := isbnMenor2(a2^.hi);
end;

function contarPrestamosSocio(a: arbol; socio: integer): integer;
begin
  if (a = nil) then
    contarPrestamosSocio := 0
  else begin
    if (a^.elem.numSocio = socio) then
      contarPrestamosSocio := 1
    else
      contarPrestamosSocio := 0;
    contarPrestamosSocio := contarPrestamosSocio +
                            contarPrestamosSocio(a^.hi, socio) +
                            contarPrestamosSocio(a^.hd, socio);
  end;
end;

procedure contarPrestamosSocio2(a2: arbol2; socio: integer; var c: integer);
var
  l: Lista;
begin
  if (a2 <> nil) then begin
    l := a2^.pri;
    while (l <> nil) do begin
      if (l^.elem.numSocio = socio) then
        c := c + 1;
      l := l^.sig;
    end;
    contarPrestamosSocio2(a2^.hi, socio, c);
    contarPrestamosSocio2(a2^.hd, socio, c);
  end;
end;

function prestamosEnRango(a: arbol; v1, v2: integer): integer;
begin
  if (a = nil) then
    prestamosEnRango := 0
  else begin
    if (a^.elem.ISBN >= v1) and (a^.elem.ISBN <= v2) then
      prestamosEnRango := 1
    else
      prestamosEnRango := 0;
    prestamosEnRango := prestamosEnRango +
                        prestamosEnRango(a^.hi, v1, v2) +
                        prestamosEnRango(a^.hd, v1, v2);
  end;
end;

function prestamosEnRango2(a2: arbol2; v1, v2: integer): integer;
var
  l: Lista;
  total: integer;
begin
  if (a2 = nil) then
    prestamosEnRango2 := 0
  else begin
    total := 0;
    if (a2^.ISBN >= v1) and (a2^.ISBN <= v2) then begin
      l := a2^.pri;
      while (l <> nil) do begin
        total := total + 1;
        l := l^.sig;
      end;
    end;
    prestamosEnRango2 := total +
                         prestamosEnRango2(a2^.hi, v1, v2) +
                         prestamosEnRango2(a2^.hd, v1, v2);
  end;
end;

// =====================
// Lista2: acumulación ISBN
// =====================
procedure agregarLista2(var l: Lista2; isbn: integer);
var
  aux: Lista2;
begin
  aux := l;
  while (aux <> nil) and (aux^.elem.ISBN <> isbn) do
    aux := aux^.sig;

  if (aux <> nil) then
    aux^.elem.totalPrestaciones := aux^.elem.totalPrestaciones + 1
  else begin
    new(aux);
    aux^.elem.ISBN := isbn;
    aux^.elem.totalPrestaciones := 1;
    aux^.sig := l;
    l := aux;
  end;
end;

procedure recorrerArbol1(a: arbol; var l2: Lista2);
begin
  if (a <> nil) then begin
    agregarLista2(l2, a^.elem.ISBN);
    recorrerArbol1(a^.hi, l2);
    recorrerArbol1(a^.hd, l2);
  end;
end;

procedure recorrerArbol2(a2: arbol2; var l2: Lista2);
var
  l: Lista;
begin
  if (a2 <> nil) then begin
    l := a2^.pri;
    while (l <> nil) do begin
      agregarLista2(l2, l^.elem.ISBN);
      l := l^.sig;
    end;
    recorrerArbol2(a2^.hi, l2);
    recorrerArbol2(a2^.hd, l2);
  end;
end;

// =====================
// Programa principal
// =====================
var
  a: arbol;
  a2: arbol2;
  l2: Lista2;
  p: prestamo;
  i: integer;
begin
  a := nil; a2 := nil; l2 := nil;

  // Datos de prueba
  for i:=1 to 10 do begin
    p.numSocio := random(5)+1;
    p.ISBN := random(100)+1;
    insertarArbol(a, p);
    insertarArbol2(a2, p);
  end;

  writeln('ISBN mayor en arbol1: ', isbnMayor(a));
  writeln('ISBN menor en arbol2: ', isbnMenor2(a2));

  writeln('Prestamos del socio 3 en arbol1: ', contarPrestamosSocio(a, 3));
  i := 0;
  contarPrestamosSocio2(a2, 3, i);
  writeln('Prestamos del socio 3 en arbol2: ', i);

  writeln('Prestamos entre 10 y 50 en arbol1: ', prestamosEnRango(a, 10, 50));
  writeln('Prestamos entre 10 y 50 en arbol2: ', prestamosEnRango2(a2, 10, 50));

  recorrerArbol1(a, l2);
  recorrerArbol2(a2, l2);

  writeln('=== Lista2 de ISBN acumulados ===');
  while (l2 <> nil) do begin
    writeln('ISBN: ', l2^.elem.ISBN, '  Total: ', l2^.elem.totalPrestaciones);
    l2 := l2^.sig;
  end;
end.
