program act1;
type
 oficinas = record
	cod : integer;
	dni : integer;
	valor : real;
 end;
 
 vector = array[1..300] of oficinas;
 
 
procedure cargarVecor(var v : vector);

 procedure leerOficinas(var o : oficinas);
 begin
  writeln('ingrese el codigo de oficina');
  readln(o.cod);
  if(o.cod <> 0) then begin
   writeln('ingrese el dni del propietario');
   readln(o.dni);
   writeln('ingrese el valor de la expensa');
   readln(o.valor);
  end;
 end;
 
 procedure agregarVector(var v : vector; var dimL : integer; o : oficinas);
 begin
  dimL := dimL + 1;
  v[dimL] := o;
 end;

var
 o : oficinas;
begin
 dimL := 0;
 
 leerOficinas(o);
 while(o.cod <> 0) or (dimL := 300) do begin
  agregarVector(v, dimL, o);
  leerOficinas(0);
 end;
end;
 
procedure ordenarVector(var v : vector; dimL : integer);
var
 i, j, pos : integer;
 item : oficinas;
begin
 for i:=1 to dimL-1 do begin
  pos := i 
  for j:= i + 1 to dimL do begin
   if(v[j].cod < v[pos].cod) then
    pos := j;
    
   item := v[pos];
   v[pos] := v[i];
   v[i] := item;
  end;
 end;
end;
 
procedure realizarBusquedaDicotomica(v : vector; dimL : integer);

 procedure busqueda(v : vector; dimL : integer; codigo : integer; var pos : integer; var encontrado : boolean);
 var
  mid : integer;
 begin
  mid := (1+dimL) div 2;
  if(codigo = v[mid].cod) then begin
   pos := mid;
   encontrado := true;
  end;
  else begin
   if(cod < v[mid].cod) hen
    busqueda(v, mid-1, codigo, pos, encontrado);
   else
    busqueda(v, mid+1, codigo, pos, encontrado);
  end;
 end;

var
 codigo: integer;
 pos : integer;
 encontrado : boolean;
begin
 writeln('ingrese un codigo');
 readln(codigo);
 
 busqueda(v, dimL, codigo, pos, encontrado);	
 
 if(encontrado = false) then
  pos := 0;
  writeln('no se encontro la oficina');
 else
  writeln(v[pos].dni);
end;
 
procedure calcularTotalExpensas(v : vector; dimL : integer)
 
 function totalExpensas(v : vector; dimL : integer) : real;
 begin
  if(v <= dimL) then begin
   totalExpensas := totalExpensas(v, dimL - 1) + v[dimL].valor;
  end;
 end;

var
 total : real;
begin
 total := totalExpensas(v, dimL);
 
 writeln('el total de expensas es de: ', total);
end;
 
var
 v : vector; 
 dimL : integer;
begin
 cargarVector(v, dimL); {a}
 ordenarVector(v, dimL); {b}
 realizarBusquedaDicotomica(v, dimL); {c}
 calcularTotalExpensas(v, dimL); {d}
end.
