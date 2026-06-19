program programaVectores.pas;
type
 vnums = array [1..50] of integer;
var
 ale : integer;
 numeros : vnums;
 a, b : integer;
 dimL : integer;

procedure ImprimirVector(numeros : vnums, dimL : integer);
var
 i : integer
begin
 for i := 1 to dimL do
 begin
  writeln(numeros[i]);
 end
 
 for i := dimL downto 1 do
 begin
  writeln(numeros[i]);
 end
end

procedure CargarVector(var numeros: vnums; a, b: integer; var dimL : integer);
var
 i: integer;
begin
 i:=1;
 while (i <> 0) and (i <=50) do
 begin
  ale := random(b - a + 1) + a;
  numeros[i] := ale;
  writeln(numeros[i]);
  readln;
  i := i + 1;
  dimL := dimL + 1;
 end
end

begin
 randomize;
 writeln('ingrese un valor');
 readln(a);
 
 writeln('ingrese otro valor');
 readln(b);
 
 dimL := 0;
 CargarVector(numeros, a, b, dimL);
 
 ImprimirVector(numeros, dimL);
end.

