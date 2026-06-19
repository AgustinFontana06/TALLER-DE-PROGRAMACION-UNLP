program ejemploArrays;
type
 vector = array[1..10] of integer;
 
procedure armarVector(var v : vector; var dimL : integer);
var
 i : integer;
 num : integer;
begin
 i := 1;
 num := Random(11);
 while(i <= 10) and(num <> 0) do begin
  writeln(num);
  v[i] := num;
  dimL := dimL + 1;
  num := Random(11);
  i := i + 1;
 end;
end;

procedure ordenarVector(var v : vector; dimL : integer);
var
 i, j, pos, item : integer;
begin
 for i := 1 to dimL - 1 do begin
   pos := i;
   for j := i + 1 to dimL do begin
     if v[j] < v[pos] then
       pos := j;
   end;
   // el swap va aquí, fuera del for j
   item := v[pos];
   v[pos] := v[i];
   v[i] := item;
 end;
end;

 
procedure mostrarVectorOrdenado(v : vector; dimL : integer; i : integer);
begin
 if(i <= dimL) then begin
  writeln(v[i]);
  mostrarVectorOrdenado(v, dimL, i + 1);
 end;
end;
 
procedure realizarBusqueda(v : vector; dimL : integer);

  procedure busquedaDicotomica(v : vector; ini, fin: integer; var pos: integer; num: integer; var encontrado: boolean);
  var
    medio : integer;
  begin
    if (ini > fin) then begin
      encontrado := false;
      pos := -1;
    end
    else begin
      medio := (ini + fin) div 2;
      if (v[medio] = num) then begin
        pos := medio;
        encontrado := true;
      end
      else if (v[medio] > num) then
        busquedaDicotomica(v, ini, medio-1, pos, num, encontrado)
      else
        busquedaDicotomica(v, medio+1, fin, pos, num, encontrado);
    end;
  end;

var
  num, pos: integer;
  encontrado: boolean;
begin
  writeln('Ingrese un numero y buscaremos su posicion');
  readln(num);
  encontrado := false;

  if (dimL <> 0) then
    busquedaDicotomica(v, 1, dimL, pos, num, encontrado)
  else
    writeln('Vector vacio');

  if (encontrado) then
    writeln('El numero se encontro en la posicion: ', pos)
  else
    writeln('El numero no se encontro');
end;

 
var
 v : vector;
 dimL : integer;
 i : integer;
begin
 dimL := 0;
 randomize;
 armarVector(v, dimL);
 ordenarVector(v, dimL);
 
 i := 1;
 writeln('vector ordenado: ');
 mostrarVectorOrdenado(v, dimL, i);
 
 realizarBusqueda(v, dimL);
end.
