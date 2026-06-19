program act2;
type
  Lista = ^nodo;
  nodo = record
    elem : integer;
    sig  : Lista;
  end;

procedure agregarAdelante(var pri : Lista; ale : integer);
var
  aux : Lista;
begin
  new(aux);
  aux^.elem := ale;
  aux^.sig := pri;
  pri := aux;
end;

function crearLista(var pri : Lista) : Lista;
var
  ale : integer;
begin
  ale := random(101) + 100;   { valores entre 100 y 200 }
  agregarAdelante(pri, ale);
  if (ale <> 100) then
    crearLista := crearLista(pri)
  else
    crearLista := pri;
end;

procedure imprimirValores(l : Lista);
begin
  if(l <> nil) then begin
    writeln(l^.elem);
    imprimirValores(l^.sig);
  end;
end;

procedure imprimirInverso(l : lista);
begin
  if(l <> nil) then begin
    imprimirInverso(l^.sig);
    writeln(l^.elem);
  end;
end;

function calcularMinimo(l : Lista; min : integer): integer;
begin
  if (l <> nil) then begin
    if (l^.elem < min) then
      min := l^.elem;
    calcularMinimo := calcularMinimo(l^.sig, min);
  end
  else
    calcularMinimo := min;
end;

function buscarValor(l : Lista; valor : integer; encontrado : boolean) : boolean;
begin
  if(l = nil) then
    buscarValor := encontrado
  else begin
    if (l^.elem = valor) then begin
      encontrado := true;
      buscarValor := encontrado;
    end
    else
      buscarValor := buscarValor(l^.sig, valor, encontrado);
  end;
end;

var
  pri, l : Lista;
  min, valor : integer;
  encontre : boolean;
begin
  pri := nil;
  randomize();
  l := crearLista(pri);   { a }

  writeln('Lista generada:');
  imprimirValores(l);     { b }

  writeln('Lista en orden inverso:');
  imprimirInverso(l);     { c }

  min := 9999;
  min := calcularMinimo(l, min);   { d }
  writeln('El minimo es: ', min);

  writeln('Ingrese un valor a buscar: ');
  readln(valor);
  encontre := buscarValor(l, valor, false);   { e }
  if encontre then
    writeln('El valor ', valor, ' se encontro en la lista')
  else
    writeln('El valor ', valor, ' NO se encontro en la lista');
end.
