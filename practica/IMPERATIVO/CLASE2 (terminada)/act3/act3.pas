program act3;
type
 indice = 1..20;
 vector = array[indice] of integer;


procedure armarArreglo(var numeros : vector; dimL : integer);
var
 ale : integer;
begin
 if(dimL <= 20) then begin
  ale := random(1251) + 300;
  numeros[dimL] := ale;
  armarArreglo(numeros, dimL+1);
 end;
end;

procedure ordenarVector(numeros : vector; dimL : integer);
var
 i, j, pos, item : integer;
begin
 for i:=1 to dimL - 1 do begin
  pos:= i;
  for j:=i+1 to dimL do begin
   if numeros[j] < numeros[pos] then pos := j;
  end;
  
  item := numeros[pos];
  numeros[pos] := numeros[i];
  numeros[i] := item;
 end;
end;

procedure mostrarArreglo(numeros : vector; ini : integer);
begin
 if(ini <=20) then begin
  writeln(numeros[ini]);
  mostrarArreglo(numeros, ini + 1);
 end;
end;

procedure busquedaDicotomica(v : vector; ini, fin : indice; dato : integer; var pos : integer);
var
  medio : integer;
begin
  if (ini > fin) then
    pos := -1
  else begin
    medio := (ini + fin) div 2;
    if (v[medio] = dato) then
      pos := medio
    else if (dato < v[medio]) then
      busquedaDicotomica(v, ini, medio - 1, dato, pos)
    else
      busquedaDicotomica(v, medio + 1, fin, dato, pos);
  end;
end;

var
 numeros : vector;
 ini, fin : indice;
 dato : integer;
 pos : integer;
begin
 randomize();
 armarArreglo(numeros, 1); {a}
 ordenarVector(numeros, 20); {b}
 
 
 mostrarArreglo(numeros, 1);
 
 writeln('ingrese un numero para buscarlo');
 readln(dato);
 ini := 1;
 fin := 20;
 busquedaDicotomica(numeros, ini, fin, dato, pos); {c}
 
 if pos <> -1 then
    writeln('El valor ', dato, ' se encontro en la posicion ', pos)
  else
    writeln('El valor ', dato, ' no se encontro en el vector');
end.
