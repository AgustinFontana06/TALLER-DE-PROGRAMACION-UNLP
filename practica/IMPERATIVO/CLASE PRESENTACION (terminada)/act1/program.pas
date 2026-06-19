
Program NumAleatorio;

Var ale: integer;
Begin
  randomize;
  ale := random (100);
  writeln ('El número aleatorio generado es: ', ale);
  readln;
End.

//genera un numero integer aleatorio entre 100 numeros
