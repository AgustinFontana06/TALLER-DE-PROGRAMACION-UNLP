program ejemplo;
type
 subrango = 1..1000;

 clientes = record;
	codigo : subrango;
	email: string;
	correosSinLeer : integer;
 end;
 
 arbol = ^nodoArbol;
 
 nodoArbol = record;
	elem : clientes
	hi : arbol;
	hd: arbol;
 end;

procedure leerClientes(var c : clientes);
begin
 writeln('ingrese el numero de cliente');
 readln(c.codigo);
 if(c.codigo <> 1000) then begin
  writeln('ingrese el mail');
  readln(c.email);
  writeln('ingrese la cantidad de correos sin leer');
  readln(c.correosSinLeer);
 end;
end;

procedure agregarArbol(var a : arbol; c : clientes)
var
 aux : arbol;
begin
 if(a = nil) then begin
  new(aux);
  aux^.elem := c;
  aux^.hi := nil;
  aux^.hd := nil
  a := aux;
 end;
 else begin
  if(c.codigo >= a^.elem.codigo) then
   agregarArbol(a^.hd, c);
  else
   agregarArbol(a^.hi, c);
 end;
end; 

procedure armarArbol(var a : arbol);
var
 c : clientes;
begin
 leerClientes(c);
 while(c.codigo <> 1000) do begin
  agregarArbol(a, c);
  leerClientes(c);
 end;
end;
 
function buscarCodigo(a : arbol; cod : integer) : integer;
begin
 if(a = nil) then
  buscarCodigo := -1;
 else begin
  if(a^.elem.codigo = cod) then
   buscarCodigo := a^.elem.correosSinLeer;
  else if (a^.elem.codigo > cod) then
   buscarCodigo := buscarCodigo(a^.hi, cod);
   else
    buscarCodigo := buscarCodigo(a^.hd, cod);
 end;
end;
 
procedure imprimirNumeros(a : arbol);
begin
 if(a <> nil) then begin
  imprimirNumeros(a^.hd);
  writeln(a^.elem.codigo);
  imprimirNumeros(a^.hi);
 end;
end;
 
function buscarMail(a : arbol, mail : string) : boolean;
var
 encontre : boolean;
begin
 if(a = nil) then
  buscarMail := false;
 else
  if(a^.elem.email = mail) then
   buscarMail := true;
  else begin
   encontre := buscarMail(a^.hi, mail);
   if(not encontre) then
    encontre := buscarMail(a^.hd, mail);
    
   buscarMail := encontre;
  end;
end;
 
var
 a : arbol;
 cod : subrango;
 cant : integer;
 mail : string;
 existe : boolean;
begin
 a := nil;
 armarArbol(a);
 
 writeln('ingrese un codigo de cliente para ser buscado');
 readln(cod);
 
 cant := buscarCodigo(a, cod);
 
 imprimirNumeros(a);
 
 writeln('ingrese un mail para ser buscado');
 readln(mail);
 existe := buscarEmail(a, mail);
end.
