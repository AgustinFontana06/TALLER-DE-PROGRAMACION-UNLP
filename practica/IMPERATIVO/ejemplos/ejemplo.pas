program ejemplo;
type
 vector = array[1..10] of integer;
 
var
 v : vector;
 
procedure armarVector(var v : vector);
var
 i :integer;
begin
 for i:=1 to 10 do
  v[i] := Random(100);
end;

procedure imprimirVector(v : vector; i : integer);
begin
 if(i <= 10) then begin
  writeln(v[i]);
  imprimirVector(v, i + 1);
 end;
end;

var
  i : integer;
begin
 i := 1;
 armarVector(v);
 imprimirVector(v, i);
end.
