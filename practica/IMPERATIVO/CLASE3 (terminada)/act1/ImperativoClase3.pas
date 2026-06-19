{Escribir un programa que:
a. Implementar un modulo que almacene informacion de socios de un club en un arbol binario de busqueda. De cada socio se debe almacenar numero de socio, 
nombre y edad. La carga finaliza con el numero de socio 0 y el arbol debe quedar ordenado por numero de socio. La informacion de cada socio debe generarse
aleatoriamente.
* 
b. Una vez generado el arbol, realice modulos independientes que reciban el arbol como parametro para: 
    i. Informar los datos de los socios en orden creciente.
    ii. Informar los datos de los socios en orden decreciente.
    iii. Informar el número de socio con mayor edad. Debe invocar a un módulo recursivo que retorne dicho valor.
    iv. Aumentar en 1 la edad de los socios con edad impar e informar la cantidad de socios que se les aumento la edad.
    vi. Leer un nombre e informar si existe o no existe un socio con ese nombre. Debe invocar a un módulo recursivo que reciba el nombre leído y retorne verdadero o falso.
    vii. Informar la cantidad de socios. Debe invocar a un módulo recursivo que retorne dicha cantidad.
    viii. Informar el promedio de edad de los socios. Debe invocar a un módulo recursivo que retorne el promedio de las edades de los socios.

}

Program ImperativoClase3;

type rangoEdad = 12..100;
     cadena15 = string [15];
     socio = record
               numero: integer;
               nombre: cadena15;
               edad: rangoEdad;
             end;
     arbol = ^nodoArbol;
     nodoArbol = record
                    dato: socio;
                    HI: arbol;
                    HD: arbol;
                 end;
     
procedure GenerarArbol (var a: arbol);
{ Implementar un modulo que almacene informacion de socios de un club en un arbol binario de busqueda. De cada socio se debe almacenar numero de socio, 
nombre y edad. La carga finaliza con el numero de socio 0 y el arbol debe quedar ordenado por numero de socio. La informacion de cada socio debe generarse
aleatoriamente. }

  Procedure CargarSocio (var s: socio);
  var vNombres:array [0..9] of string= ('Ana', 'Jose', 'Luis', 'Ema', 'Ariel', 'Pedro', 'Lena', 'Lisa', 'Martin', 'Lola'); 
  
  begin
    s.numero:= random (51) * 100;
    If (s.numero <> 0)
    then begin
           s.nombre:= vNombres[random(10)];
           s.edad:= 12 + random (79);
         end;
  end;  
  
  Procedure InsertarElemento (var a: arbol; elem: socio);
  Begin
    if (a = nil) 
    then begin
           new(a);
           a^.dato:= elem; 
           a^.HI:= nil; 
           a^.HD:= nil;
         end
    else if (elem.numero < a^.dato.numero) 
         then InsertarElemento(a^.HI, elem)
         else InsertarElemento(a^.HD, elem); 
  End;
  
var unSocio: socio;  
Begin
 writeln;
 writeln ('----- Ingreso de socios y armado del arbol ----->');
 writeln;
 a:= nil;
 CargarSocio (unSocio);
 while (unSocio.numero <> 0)do
  begin
   InsertarElemento (a, unSocio);
   CargarSocio (unSocio);
  end;
 writeln;
 writeln ('//////////////////////////////////////////////////////////');
 writeln;
end;

procedure InformarSociosOrdenCreciente (a: arbol);
{ Informar los datos de los socios en orden creciente. }
  
  procedure InformarDatosSociosOrdenCreciente (a: arbol);
  begin
    if ((a <> nil)) then begin 
		InformarDatosSociosOrdenCreciente (a^.HI);
		writeln ('Numero: ', a^.dato.numero, ' Nombre: ', a^.dato.nombre, ' Edad: ', a^.dato.edad);
		InformarDatosSociosOrdenCreciente (a^.HD);
	end;		
  end;

Begin
 writeln;
 writeln ('----- Socios en orden creciente por numero de socio ----->');
 writeln;
 InformarDatosSociosOrdenCreciente (a);
 writeln;
 writeln ('//////////////////////////////////////////////////////////');
 writeln;
end;

procedure InformarSociosOrdenDecreciente (a : arbol);

 procedure InformarDatosSociosOrdenDecreciente(a: arbol);
 begin
  if(a <> nil) then begin
	InformarDatosOrdenDecreciente(a^.HD);
	writeln ('Numero: ', a^.dato.numero, ' Nombre: ', a^.dato.nombre, ' Edad: ', a^.dato.edad);
	InformarDatosOrdenDecreciente(a^.HI);
  end;
 end;
begin
 writeln;
 writeln ('----- Socios en orden creciente por numero de socio ----->');
 writeln;
 InformarDatosSociosOrdenDecreciente (a);
 writeln;
 writeln ('//////////////////////////////////////////////////////////');
 writeln;
end;

procedure InformarNumeroSocioConMasEdad (a: arbol);
{ Informar el numero de socio con mayor edad. Debe invocar a un modulo recursivo que retorne dicho valor.  }

     procedure actualizarMaximo(var maxValor,maxElem : integer; nuevoValor, nuevoElem : integer);
	begin
	  if (nuevoValor >= maxValor) then
	  begin
		maxValor := nuevoValor;
		maxElem := nuevoElem;
	  end;
	end;
	procedure NumeroMasEdad (a: arbol; var maxEdad: integer; var maxNum: integer);
	begin
	   if (a <> nil) then
	   begin
		  actualizarMaximo(maxEdad,maxNum,a^.dato.edad,a^.dato.numero);
		  numeroMasEdad(a^.hi, maxEdad,maxNum);
		  numeroMasEdad(a^.hd, maxEdad,maxNum);
	   end; 
	end;

var maxEdad, maxNum: integer;
begin
  writeln;
  writeln ('----- Informar Numero Socio Con Mas Edad ----->');
  writeln;
  maxEdad := -1;
  NumeroMasEdad (a, maxEdad, maxNum);
  if (maxEdad = -1) 
  then writeln ('Arbol sin elementos')
  else begin
         writeln;
         writeln ('Numero de socio con mas edad: ', maxNum);
         writeln;
       end;
  writeln;
  writeln ('//////////////////////////////////////////////////////////');
  writeln;
end;

procedure AumentarEdadNumeroImpar (a: arbol);
{Aumentar en 1 la edad de los socios con edad impar e informar la cantidad de socios que se les aumento la edad.}
  
  function AumentarEdad (a: arbol): integer;
  var resto: integer;
  begin
     if (a = nil) 
     then AumentarEdad:= 0
     else begin
            resto:= a^.dato.edad mod 2;
            if (resto = 1) then a^.dato.edad:= a^.dato.edad + 1;
            AumentarEdad:= resto + AumentarEdad (a^.HI) + AumentarEdad (a^.HD); {watafac}
          end;  
  end;
  
begin
  writeln;
  writeln ('----- Cantidad de socios con edad aumentada ----->');
  writeln;
  writeln ('Cantidad: ', AumentarEdad (a));
  writeln;
  writeln;
  writeln ('//////////////////////////////////////////////////////////');
  writeln;
end;

procedure informarExistenciaNombreSocio(a : arbol);

 function compararNombre(nom1, nom2 : string) : boolean;
 begin
  if(nom1 = nom2) then
   compararNombre := true
  else
   compararNombre := false;
 end;

 procedure buscarNombre(a : arbol; nom : string; var encontre : boolean);
 begin
  if (a <> nil) then begin
   if(compararNombre(a^.dato.nombre, nom)) then
    encontre := true
   else begin
    buscarNombre(a^.hi, nom, encontre);
    buscarNombre(a^.hd, nom, encontre);
   end;
  end
  else
   encontre := false;
 end;
 
var
 nom : string;
 encontre : boolean;
begin
 writeln('ingrese un nombre');
 readln(nom);
 
 encontre := false;
 buscarNombre(a,nom, encontre);
 
 if(encontre = true) then
  writeln('el nombre a buscar fue encontrado')
 else
  writeln('el nombre a bsucar no fue encontrado');
end;

procedure InformarCantidadSocios(a : arbol);

 procedure contarSocios(a : arbol; var total : integer);
 begin
  if(a <> nil) then begin
   total := total + 1;
   contarSocios(a^.hd, total);
   contarSocios(a^.hi, total);
  end
 end;
 
var
 total : integer;
begin
 total := 0;
 contarSocios(a, total);
 writeln('la cantidad de socios es de: ', total);
end;

procedure InformarPromedioDeEdad(a: arbol);

 procedure calcular(a : arbol; var total : real; var c : integer);
 begin
  if(a <> nil) then begin
   c := c + 1;
   total := total + a^.dato.edad;
   calcular(a^.hd, total, c);
   calcular(a^.hi, total, c);
  end
 end;
 
 function calcularPromedio(total : real; c : integer) : real;
 begin
  calcularPromedio := total/c;
 end;
 
var
 promedio : real;
 total : real;
 contador : integer;
begin
 total := 0;
 contador := 0;
 calcular(a, total, contador);
 promedio := calcularPromedio(total, contador);
 
 writeln('el promedio de las edades es de: ', promedio);
end;

procedure InformarNumeroSocioMasGrande(a : arbol);

 procedure calcularNumeroSocioMayor(a : arbol; var max : integer; var codigo : integer);
 begin
  if(a <> nil) then begin
   if(a^.dato.numero > max) then
    max := a^.dato.numero;
    codigo := max;
   calcularNumeroSocioMayor(a^.hi, max, codigo); 
  end;
 end;
 
var
 codMax : integer;
 max : integer;
begin
 max := -999;
 calcularNumeroSocioMayor(a, max, codMax);
 writeln('el numero de socio mayor es: ', codMax);
end;

procedure InformarDatosSociosConCodigoMasChicos(a : arbol);
 
 procedure encontrarSocioMasChico(a : arbol; var codMin : integer; var socioMin : arbol);
 begin
  if(a <> nil) then begin
   if(a^.dato.numero < codMin) then
    codMin := a^.dato.numero;
   encontrarSocioMasChico(a, codMin, socioMin);
  end;
  
  if(a^.hi = nil) then
   socioMin := a;
 end;

 procedure imprimirDatos(socioMin : arbol);
 begin
  writeln(socioMin^.dato.numero);
  writeln(socioMin^.dato.nombre);
  writeln(socioMin^.dato.edad); 
 end;
 
var
 codMin : integer;
 socioMin : arbol; 
begin
 codMin := 9999;
 encontrarSocioMasChico(a, codMin, socioMin);
 ImprimirDatos(socioMin)
end;

procedure InformarSiExisteSocioConEseMonto(a : arbol);

 function existeValor(a : arbol; valor : integer) : boolean;
 begin
  if(a <> nil) then begin
   if(a^.dato.numero = valor) then
    existeValor := true
   else if(a^.dato.numero > valor) then
    existeValor := existeValor(a^.hi, valor)
   else
    existeValor := existeValor(a^.hd, valor);
  end
  else
   existeValor := false;
 end;
 
var
 valor : integer;
 existe : boolean;
begin
 writeln('ingrese un valor');
 read(valor);
 existe := existeValor(a, valor);
 if(existe = true) then
  writeln('se encontro el socio con el valor ingresado')
 else
  writeln('no se encntro el socio con el valor ingresado')
end;

procedure InformarCantidadSociosRango(a : arbol);

 function encontrarSocios(a : arbol; valor1, valor2 : integer): integer;
 begin
  if (a = nil) then
    encontrarSocios := 0
  else begin
    if (a^.dato.numero >= valor1) and (a^.dato.numero <= valor2) then
      encontrarSocios := 1
    else
      encontrarSocios := 0;
    encontrarSocios := encontrarSocios + encontrarSocios(a^.HI, valor1, valor2) + encontrarSocios(a^.HD, valor1, valor2);
  end;
end;

 
var 
 valor1, valor2 : integer;
 cantSocios : integer;
begin
 writeln('ingrese un valor');
 readln(valor1);
 writeln('ingrese otro valor');
 readln(valor2);
 

 cantSocios := encontrarSocios(a, valor1, valor2);
 writeln('la cantidad de socios en el que su numero se encuentra en ese rango es de: ', cantSocios);
end;

var a: arbol; 
Begin
  randomize;
  GenerarArbol (a);
  InformarSociosOrdenCreciente (a);
  InformarSociosOrdenDecreciente (a);
  InformarNumeroSocioConMasEdad (a);
  AumentarEdadNumeroImpar (a);
  
  InformarExistenciaNombreSocio (a);
  InformarCantidadSocios (a); 
  InformarPromedioDeEdad (a); 
  
  InformarNumeroSocioMasGrande(a); 
  InformarDatosSociosConCodigoMasChicos(a); 
  InformarSiExisteSocioConEseMonto(a); 
  InformarCantidadSociosRango(a); 
  
End.
