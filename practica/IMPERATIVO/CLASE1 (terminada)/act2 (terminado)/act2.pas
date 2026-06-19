program act2;
const
 dimF = 300;
type
 Oficinas = record
  id : integer;
  dni : integer;
  valor : real;
 end;
 
 vectorOficina = array[1..dimF] of Oficinas;
 
procedure leerRegistro(var o : Oficinas);
begin 
 writeln('ingrese id');
 readln(o.id);
 if(o.id <> -1) then
 begin
  writeln('ingrese dni');
  readln(o.dni);
  writeln('ingrese valor');
  readln(o.valor);
 end;
end;
 
procedure crearVector(var vector : vectorOficina; var dimL : integer);
var
 o : Oficinas;
 i : integer;
begin
 leerRegistro(o);
 i := 1;
 while(o.id <> -1) and (dimL < dimF) do
 begin
  vector[i].id := o.id;
  vector[i].dni := o.dni;
  vector[i].valor := o.valor;
  i := i + 1;
  dimL := dimL + 1;
  leerRegistro(o);
 end;
end;
 
procedure ordenarVectorSeleccion(var vector : vectorOficina; dimL : integer);
var
 i, j, pos : integer;
 item : Oficinas;
begin
 for i:=1 to dimL - 1 do
 begin
  pos := 1;
  for j:= i+1 to dimL do
  begin
   if vector[j].id < vector[pos].id then
    pos:= j;
  end;
  
  item := vector[pos];
  vector[pos]:= vector[i];
  vector[i] := item;
 end;
end;
 
procedure ordenarVectorInsercion(var vector : vectorOficina; dimL : integer);
var
 i, j: integer;
 actual: Oficinas;
begin
 for i:= 2 to dimL do
 begin
  actual := vector[i];
  j := i - 1;
  while (j > 0) and (vector[j].id > actual.id) do
  begin
   vector[j+1] := vector[j];
   j := j - 1;
  end;
  vector[j+1] := actual;
 end;
end;
 
var
 vector : vectorOficina;
 dimL : integer;
begin
 dimL := 0;
 crearVector(vector, dimL);
 
 ordenarVectorSeleccion(vector, dimL);
 
 ordenarVectorInsercion(vector, dimL);
end.
