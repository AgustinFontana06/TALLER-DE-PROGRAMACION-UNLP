program NumAleatorio;
var
 ale: integer;
 a, b, f : integer;
 i: integer;
begin
 writeln ('Ingrese un numero para representar un extremo del rango');
 readln (a);
 writeln ('Ingrese otro numero para representar el otro extremo del rango');
 readln (b);
 writeln ('ingrese un numero');
 readln (f);
 
 
 ale := 0;
 while(ale <> f) do
 begin
  randomize;
  ale := random (b - a + 1) + a;
  writeln ('El número aleatorio generado es: ', ale);
  readln;
 end
end.

//actividad1
//b) entre un rango de 20 numeros elije aleatoriamente uno de ellos

