program actividad3;
type
 subrango = 1..8;
 
 pelicula = record
	codP : integer;
	codG: subrango;
	puntaje : real
 end;
 
 ListaP = ^nodo;
 
 nodo = record
	elem : pelicula;
	sig : ListaP;
 end;
 
 vpelicula = array[subrango] of ListaP;
 
 vcont = array[subrango] of pelicula;

procedure inicializar(var peliculas : vpelicula);
var
 i : integer;
begin
 for i:=1 to 8 do
 begin
  peliculas[i] := niL;
 end;
end;

procedure agregarAtras(var pri : ListaP; p : pelicula; var ult : ListaP);
var 
 nue : ListaP;
begin
 new(nue);
 nue^.elem := p;
 nue^.sig := nil;
 if pri <> nil then
  ult^.sig := nue
 else
  pri := nue;
 ult := nue;
end;

procedure leerPelicula(var p : pelicula);
begin
  writeln('Ingrese -1 como codigo de pelicula para finalizar.');
  write('Codigo de pelicula: ');
  readln(p.codP);
  if p.codP <> -1 then begin
    write('Codigo de genero (1-8): ');
    readln(p.codG);
    write('Puntaje: ');
    readln(p.puntaje);
  end;
end;

procedure cargarDatos(var peliculas : vpelicula; var ult : vpelicula);
var
 p : pelicula;
begin
	leerPelicula(p);
	while(p.codP <> -1) do begin
	 agregarAtras(peliculas[p.codG], p, ult[p.codG]);
	 leerPelicula(p);
	end;
end;

function maxCodigo(pri : ListaP): pelicula;
var
 max : pelicula;
begin
 max.codP := -1;
 max.puntaje := -999;

 if pri <> nil then begin
  max := pri^.elem;
  pri := pri^.sig;
  
  while(pri <> nil) do begin
   if pri^.elem.puntaje > max.puntaje then
    max := pri^.elem;
   pri := pri^.sig;
  end;
 end;
 maxCodigo := max;
end;

procedure obtenerMaximos(peliculas : vpelicula; var vectorMaximos : vcont);
var
 i : subrango;
begin
 for i:=1 to 8 do begin
  vectorMaximos[i] := maxCodigo(peliculas[i]);
 end;
end;

procedure ordenarVector(var vectorMaximos : vcont);
var
 i, j, pos : subrango;
 item : pelicula;
begin
 for i:=1 to 7 do begin
  pos := i;
  for j:= i+1 to 8 do
   if vectorMaximos[j].puntaje > vectorMaximos[pos].puntaje then begin
    pos := j;
   end;
   
  item := vectorMaximos[pos];
  vectorMaximos[pos] := vectorMaximos[i];
  vectorMaximos[i] := item;
 end;
end;

procedure mostrarVector(vectorMaximos : vcont);
var
 i : subrango;
 minimo : pelicula;
 encontrado : boolean;
begin
 writeln('resultados finales');
 i := 1;
 
 while (i <= 8) and (vectorMaximos[i].codP = -1) do begin
  i := i + 1;
 end;
  
 if i <= 8 then
  writeln('El codigo de pelicula con mayor puntaje es: ', vectorMaximos[i].codP)
 else
  writeln('No se encontraron peliculas para procesar.');
  
  i := 8;
  encontrado := false;
  while (i >= 1) and (not encontrado) do begin
    if vectorMaximos[i].codP <> -1 then begin
      minimo := vectorMaximos[i];
      encontrado := true;
    end;
    i := i - 1;
  end;
  
  if encontrado then
    writeln('El codigo de pelicula con MENOR puntaje es: ', minimo.codP);
end;

var
 peliculas : vpelicula;
 ult: vpelicula;
 vectorMaximos : vcont;
begin
 inicializar(peliculas);
 inicializar(ult);
 cargarDatos(peliculas, ult);
 obtenerMaximos(peliculas, vectorMaximos);
 ordenarVector(vectorMaximos);
 mostrarVector(vectorMaximos);
end.
