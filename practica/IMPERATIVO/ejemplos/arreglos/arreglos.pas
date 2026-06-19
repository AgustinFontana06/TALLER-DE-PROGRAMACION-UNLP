program arreglos;
type
 vector = array[1..10] of integer;

procedure armarVector(var v : vector);
var
 i : integer;
begin
 for i:=1 to 10 do
  v[i] := Random(100) + 1;
end;

procedure mostrarVector(v : vector);
var
 i : integer;
begin
 for i:=1 to 10 do
  writeln(v[i]);
end;

procedure ordenarVector(var v : vector);
var
 i, j, pos : integer;
 item : integer;
begin
 for i:=1 to 9 do begin
  pos := i;
  for j:= pos + 1 to 10 do begin
   if(v[j] < v[pos]) then
    pos := j;
  end;
  
  item := v[pos];
  v[pos] := v[i];
  v[i] := item;
 end;
end;

procedure busquedaDicotomica(v : vector; ini : integer; fin : integer; var pos : integer; num :integer; var encontrado : boolean);
var
 medio : integer;
begin
 if(fin < ini) then begin
  encontrado := false;
  pos := -1; 
 end
 else begin
  medio := (ini+fin) div 2;
  if(v[medio] = num) then begin
   pos := medio;
   encontrado := true;
  end
  else
   if(num > v[medio]) then
    busquedaDicotomica(v, ini+1, fin, pos, num, encontrado)
   else
    busquedaDicotomica(v, ini, fin-1, pos, num, encontrado); 
 end;
end;

var
 v : vector;
 pos : integer;
 encontrado : boolean;
 num : integer;
begin
 randomize;
 armarVector(v); 
 writeln();
 writeln('vector sin ordenar');
 mostrarVector(v);
 ordenarVector(v);
 writeln();
 writeln('vector ordenado');
 mostrarVector(v);
 
 
 writeln('ingrese un numer');
 readln(num);
 encontrado := false;
 busquedaDicotomica(v, 1, 10, pos, num, encontrado);
 if(encontrado = true) then
  writeln('valor encontrado en la posicion: ', pos)
 else
  writeln('valor no encontrado: ', pos);
end. 
