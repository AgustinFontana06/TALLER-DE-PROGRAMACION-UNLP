program clase1MI;
const dimF = 50;
type
 codP = 0..15;
 cantV = 1..99;
 rango = 0..dimF;
 dias = 0..31;
 
 vectorV = array[rango] of Ventas;
 
 Ventas = record
	dia : dias;
	codigo_producto : codP;
	cantidad_vendida : cantV;
 end
 
 elemento = record
   codigoP: rango1;
   cantTotal: integer;
 end;
 
 lista = ^nodo;
 nodo = record
  dato: elemento;
  sig: lista;
 end;
 
procedure leerVenta(var v : Ventas);
begin
 Randomize;
    write ('Dia: ');
    v.dia:= random(32);
    writeln (v.dia);
    if (v.dia <> 0)
    then begin
           write ('Codigo de producto: ');
           v.codigo_producto:= random(16) + 1;
           writeln (v.codigo_producto);
           write ('Ingrese cantidad (entre 1 y 99): ');
           readln (v.cantidad_vendida);
         end;
end
 
procedure hacerVentas(var ventas : vectorV; var dimL : integer);
var
 v : Ventas;
 i : integer;
begin
 leerVenta(v);
 while (v.dia <> 0) and (i <= 50) do
 begin
  ventas[i].dia := v.dia;
  ventas[i].codigo_producto := v.codigo_producto;
  ventas[i].cantidad_vendida := v.cantidad_vendida; 
  dimL := dimL + 1;
 end
end

procedure mostrarVentas(ventas : vectorV; dimL : integer);
var
 i : integer;
begin
 for i:= 0 to dimL do
 begin
  readln(ventas[i].dia);
  readln(ventas[i].codigo_producto);
  readln(ventas[i].cantidad_vendida);
 end
end
 
procedure ordenarVector(var ventas : vectorV; dimL : integer);
var
 i j, pos : integer;
 item : Ventas;
begin
 for i:= 1 to dimL -1 do
 begin
  pos := i;
  for j := i + 1 to dimL do
  begin
   if ventas[j].codigo_producto < ventas[pos].codigo_producto then
    pos := j;
  end
  
  item := ventas[pos];
  ventas[pos] := ventas[i]
  ventas[i] := item;
 end
end
 
procedure eliminarVector(var ventas : vectorV; var dimL : integer; rangoMin, rangoSup: codP)
var
 i : integer;
 pos : integer;
begin
 for i:= 1 to dimL do
 begin
  if(ventas[i].codigo_producto <= rangoSup) and (ventas[i].codigo_producto >= rangoMin) then
  begin
   for pos:= i to dimL - 1 do
    ventas[pos] := ventas[pos + 1];
   dimL := dimL - 1;
  end 
 end
end
 
var
 ventas : vectorV;
 dimL : integer;
 rangoMin, rangoSup: codP;
begin
 dimL := 0;
 hacerVentas(ventas, dimL);
 
 mostrarVentas(ventas, dimL);
 
 ordenarVector(ventas, dimL);
 
 mostrarVentas(ventas, dimL);
 
 writeln('ingrese un rango inferior');
 readln(rangoMin);
 
 writeln('ingrese un rango superior');
 readln(rangoSup);
 
 eliminarVector(ventas, dimL, rangoMin, rangoSup);
 
 mostrarVentas(ventas, dimL);
end.
