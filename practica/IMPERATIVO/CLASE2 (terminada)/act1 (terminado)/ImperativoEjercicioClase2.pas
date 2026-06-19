{1.- Implementar un programa que invoque a los siguientes m�dulos.
a. Un m�dulo recursivo que retorne un vector de a lo sumo 15 n�meros enteros �random� mayores a 10 y menores a 155 (incluidos ambos). La carga finaliza con 
el valor 20.
b. Un m�dulo no recursivo que reciba el vector generado en a) e imprima el contenido del vector.
c. Un m�dulo recursivo que reciba el vector generado en a) e imprima el contenido del vector.
d. Un m�dulo recursivo que reciba el vector generado en a) y devuelva la suma de los valores pares contenidos en el vector.
e. Un m�dulo recursivo que reciba el vector generado en a) y devuelva el m�ximo valor del vector.
f. Un m�dulo recursivo que reciba el vector generado en a) y un valor y devuelva verdadero si dicho valor se encuentra en el vector o falso en caso contrario.
g. Un m�dulo que reciba el vector generado en a) e imprima, para cada n�mero contenido en el vector, sus d�gitos en el orden en que aparecen en el n�mero. 
Debe implementarse un m�dulo recursivo que reciba el n�mero e imprima lo pedido. Ejemplo si se lee el valor 142, se debe imprimir 1  4  2
}

Program Clase2MI;
const dimF = 15;
      min = 10;
      max = 155;
type vector = array [1..dimF] of integer;
     

procedure CargarVector (var v: vector; var dimL: integer);

  procedure CargarVectorRecursivo (var v: vector; var dimL: integer);
  var valor: integer;
  begin
    valor:= min + random (max - min + 1);
    if ((valor <> 20 ) and (dimL < dimF)) 
    then begin
          dimL:= dimL + 1;
          v[dimL]:= valor;
          CargarVectorRecursivo (v, dimL);
         end;
  end;
  
begin
  dimL:= 0;
  CargarVectorRecursivo (v, dimL);
end;
 
procedure ImprimirVector (v: vector; dimL: integer);
var
   i: integer;
begin
     for i:= 1 to dimL do
         write ('----');
     writeln;
     write (' ');
     for i:= 1 to dimL do begin
        write(v[i], ' | ');
     end;
     writeln;
     for i:= 1 to dimL do
         write ('----');
     writeln;
     writeln;
End;     

procedure ImprimirVectorRecursivo (v: vector; dimL: integer);
begin    
 if(dimL > 0) then begin
  writeln(v[dimL]);
  ImprimirVectorRecursivo(v, dimL-1);
 end;
end; 
    
function Sumar (v: vector; dimL: integer): integer; 

  function SumarRecursivo (v: vector; pos, dimL: integer): integer;

  Begin
    if(pos > dimL) then
     SumarRecursivo := 0
    else
     if(pos <= dimL) and (v[pos] mod 2 = 0) then
      SumarRecursivo := SumarRecursivo(v, pos+1, dimL) + v[pos]
     else
      SumarRecursivo := SumarRecursivo(v, pos+1, dimL);
  End;
 
var pos: integer; 
begin
 pos:= 1;
 Sumar:= SumarRecursivo (v, pos, dimL);
end;

function  ObtenerMaximo (v: vector; dimL: integer): integer;

	function numMax(v : vector; dimL : integer) : integer;
	var
	 max : integer;
	begin
	 if(dimL = 1) then
	  numMax := v[dimL]
	 else begin
	  max := numMax(v, dimL - 1);
	  
	  if (v[dimL] > max) then
	   numMax := v[dimL]
	  else
	   numMax := max; 
	end;
   end;
	
var
 max : integer;
begin
 if (dimL < 1) then
  ObtenerMaximo := -1
 else
  ObtenerMaximo := numMax(v, dimL)
end;
     
function  BuscarValor (v: vector; dimL, valor: integer): boolean;

	function recorrido (v: vector; dimL : integer; valor: integer; encontre : boolean) : boolean;
	begin
	 if(dimL > 0) then begin
	  if (v[dimL] = valor) then
	   encontre := true;
	   recorrido := encontre
	  else
	   recorrido := recorrido(v, dimL - 1, valor, encontre);
	 end;
	  recorrido := encontre;
	end;
var
 encontre : boolean;
begin
 encontre := false;
  if(dimL < 1) then
   BuscarValor := encontre
  else
   BuscarValor := recorrido(v, dimL, valor, encontre);
end; 

procedure ImprimirDigitos (v: vector; dimL: integer);

 procedure descomponer (num : integer; dimL : integer; dig : integer);
 begin
  if(num <> 0) then begin
   dig := num MOD 10;
   writeln(dig);
   num := num DIV 10;
   descomponer(num, dimL, dig);
  end;
 end;
 
var
 i : integer;
 dig : integer;
begin    
 for i:=1 to dimL do begin
  descomponer(v[i], dimL, dig);
 end;
end; 

var dimL, suma, maximo, valor: integer; 
    v: vector;
    encontre: boolean;
Begin 
  CargarVector (v, dimL);
  writeln;
  if (dimL = 0) then writeln ('--- Vector sin elementos ---')
  else begin
   ImprimirVector (v, dimL);
   ImprimirVectorRecursivo (v, dimL);
  end;
  writeln;
  writeln;                   
  suma:= Sumar(v, dimL);
  writeln;
  writeln;
  writeln('La suma de los valores del vector es ', suma); 
  writeln;
  writeln;
  maximo:= ObtenerMaximo(v, dimL);
  writeln;
  writeln;
  writeln('El maximo del vector es ', maximo); 
  writeln;
  writeln;
  write ('Ingrese un valor a buscar: ');
  read (valor);
  encontre:= BuscarValor(v, dimL, valor);
  writeln;
  writeln;
  if (encontre) then writeln('El ', valor, ' esta en el vector')
                else writeln('El ', valor, ' no esta en el vector');
                
  writeln;
  writeln;
  ImprimirDigitos (v, dimL);
end.
