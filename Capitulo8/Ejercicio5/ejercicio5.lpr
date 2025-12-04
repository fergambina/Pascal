program ejercicio5;

const
  maxElem = 50;

type
  TVInteger = array[1..maxElem] of integer;

procedure leerTVInteger(var V: TVInteger; var N: byte);
var
  i: byte;
begin
  repeat
    write('Ingrese cantidad de elementos del vector: ');
    readln(N);
  until (N <= maxElem);
  for i := 1 to N do
      begin
        write('Ingrese el elemento ', i, ' de ', N, ' : ');
        readln(V[i]);
      end;
end;

procedure escribirTVInteger(v: TVInteger; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
      write(V[i]:4, ' ');
end;

//a)
function sumaElementos(V: TVInteger; N: byte): integer;
begin
  if N = 0 then
     sumaElementos := 0
  else
    sumaElementos := V[N] + sumaElementos(V, N - 1);
end;

//b)
procedure mostrarElementos(V: TVInteger; N: byte);
begin
  if N > 1 then
     mostrarElementos(V, N - 1);
  write(V[N]:4, ' ');
end;

//c)
procedure mostrarElementosOrdenInverso(V: TVInteger; N: byte);
begin
  write(V[N]:4, ' ');
  if N > 1 then
     mostrarElementos(V, N - 1);
end;

//d)
function maximo(V: TVInteger; N: byte): integer;
var
  maxRestantes: integer;
begin
  if N = 1 then
     maximo := V[N]
  else
    begin
      maxRestantes := maximo(V, N - 1);
      if V[N] > maxRestantes then
         maximo := V[N]
      else
        maximo := maxRestantes;
    end;
end;

//e)
function promedio(V: TVInteger; N: byte): real;
var
  suma: integer;
begin
  if N > 0 then
     begin
       suma := sumaElementos(V, N);
       promedio := suma / N;
     end;
end;

var
  V: TVInteger;
  N: byte;

begin
  leerTVInteger(V, N);
  writeln;
  writeln('==> Suma de los elementos: ', sumaElementos(V, N));
  write('==> Elementos del vector: ');
  mostrarElementos(V, N);
  writeln;
  write('==> Elementos del vector en orden inverso: ');
  mostrarElementosOrdenInverso(V, N);
  writeln;
  writeln('==> Maximo elemento del vector: ', maximo(V, N));
  writeln;
  writeln('==> Promedio de sus elementos: ', promedio(V, N):5:2);
  readln();

end.

