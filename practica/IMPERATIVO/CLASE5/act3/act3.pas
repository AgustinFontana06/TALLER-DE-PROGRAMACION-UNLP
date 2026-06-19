program act3;
type
 subrango = 1..10;
 
 producto = record
	cod : integer;
	rubro : subrango;
	stock : integer;
	precio : real;
 end;
 
 arbol = ^nodoArbol;
 
 nodoArbol = record
	elem : producto;
	hi, hd: arbol;
 end;
	
 producto2 = record
	cod : integer;
	stock : integer;
 end;
	
 vCont = array[subrango] of producto2;
 
 vCont2 = array[subrango] of integer;
	
 vector = array[subrango] of arbol;	

procedure inicializarVector(var v : vector);
var
 i : integer;
begin
 for i:= 1 to 10 do 
  v[i] := nil
end;

procedure armarVector(var v : vector);

 procedure leerProducto(var p : producto);
 begin
  p.cod := Random(100);
  
  if(p.cod <> 0) then begin
   writeln('nuevo registr');
   p.rubro := 1 + Random(10);
   p.stock := 1 + random(10000);
   p.precio := 50 + random(50);
  end;
 end;

 procedure armarArbol(var a : arbol; p : producto);
 begin
  if(a = nil) then begin
   new(a);
   a^.elem := p;
   a^.hi := nil;
   a^.hd := nil;
  end
  else begin
   if(p.cod < a^.elem.cod) then
    armarArbol(a^.hi, p)
   else
    armarArbol(a^.hd, p);
  end;
 end;

var
 p : producto;
begin
 randomize;
 leerProducto(p);
 
 while(p.cod <> 0) do begin
  armarArbol(v[p.rubro], p);
  leerProducto(p);
 end;
end;

procedure informarSiExisteCodigo(var v : vector);

 function buscarCodigo(a : arbol; codigo : integer):boolean;
 begin
  if(a = nil) then
   buscarCodigo := false
  else begin
   if(a^.elem.cod < codigo) then
    buscarCodigo := buscarCodigo(a^.hd, codigo)
    else if(a^.elem.cod > codigo) then
     buscarCodigo := buscarCodigo(a^.hi, codigo)
     else 
      buscarCodigo := true; 
  end;
 end;

var
 codigo : integer;
 rubro : subrango;
 existe : boolean;
begin
 writeln('ingrese un codigo');
 readln(codigo);
 writeln('ingrese un rubro');
 readln(rubro);
 
 existe := buscarCodigo(v[rubro], codigo);
 
 if(existe = true) then
  writeln('el codigo existe')
 else
  writeln('el codigo no existe');
end;

procedure informarCodigoYStockMax(v : vector);
 
 procedure buscarMax(a : arbol; var p : producto2);
 begin
  if (a = nil) then
  begin
    p.cod := -1;
    p.stock := 0;
  end
  else if(a^.hd <> nil) then
    buscarMax(a^.hd, p)
  else
  begin
    p.cod := a^.elem.cod;
    p.stock := a^.elem.stock;
  end;
 end;


 procedure buscarCodigos(v : vector; var cont : vCont);
 var
  i : integer;
 begin
  for i := 1 to 10 do 
   buscarMax(v[i], cont[i]);
 end;

var
 cont : vCont;
 i : integer;
begin
 buscarCodigos(v, cont);
 
 for i:=1 to 10 do begin
  writeln('codigo y stock del rubro numero: ', i);
  writeln(cont[i].cod);
  writeln(cont[i].stock);
 end
end;

procedure informarCantProductosRango(v : vector);

 procedure buscarEnArbol(a : arbol; var total : integer; cod1, cod2 : integer);
 begin
  if(a <> nil) then begin
   if (a^.elem.cod >= cod1) and (a^.elem.cod <= cod2) then
   begin
    writeln('codigo: ', a^.elem.cod);
    total := total + a^.elem.stock;
    buscarEnArbol(a^.hi, total, cod1, cod2);
    buscarEnArbol(a^.hd, total, cod1, cod2);
   end
   else if (a^.elem.cod > cod2) then
    buscarEnArbol(a^.hi, total, cod1, cod2)
   else
    buscarEnArbol(a^.hd, total, cod1, cod2);
  end;
 end;

 procedure buscarCantCodigos(v : vector; var cont : vCont2; cod1, cod2 : integer);
 var
  i : integer;
 begin
  for i :=1 to 10 do begin
   buscarEnArbol(v[i], cont[i], cod1, cod2);
  end;
 end;

 procedure inicializarVector2(var cont : vCont2);
 var
  i : integer;
 begin
  for i:=1 to 10 do 
   cont[i] := 0;
 end;

var
 cod1, cod2 : integer;
 cont : vCont2;
 i : integer;
begin
 inicializarVector2(cont);
 
 writeln('ingrese un codigo');
 readln(cod1);
 writeln('ingrese otro codigo');
 readln(cod2);
 
 buscarCantCodigos(v, cont, cod1, cod2);
 
 for i:=1 to 10 do begin
  writeln('la cantidad total de poductos para el rubro: ', i);
  writeln(cont[i]);
 end;
end;

var
 v : vector;
begin
 inicializarVector(v); {arboles en nil}
 armarVector(v); {a}
 informarSiExisteCodigo(v); {b}
 informarCodigoYStockMax(v); {c}
 informarCantProductosRango(v); {d}
end.
