program ejercicio8;

const
  max = 50;

type
  TVByte = array[1..max] of byte;
  TMByte = array[1..max, 1..max] of byte;

procedure leerConjuntoEnteros(var VEnteros: TVByte; var N: byte);
var
  i: byte;
begin
  repeat
    write('Ingrese cantidad de elementos del conjunto de enteros al que le quiera aplicar la relacion de divisibilidad: ');
    readln(N);
  until (N > 0);
  for i := 1 to N do
  begin
    write('Ingrese el elemento ', i, ': ');
    readln(VEnteros[i]);
  end;
end;

procedure generarMatrizRelacionDivisibilidad(var MatR: TMByte; VEnteros: TVByte; N: byte);
var
  i, j: byte;
begin
  for i := 1 to N do
  begin
    for j := 1 to N do
    begin
      if VEnteros[j] mod VEnteros[i] = 0 then
         MatR[i,j] := 1
      else
        MatR[i,j] := 0;
    end;
  end;
end;

procedure escribirMatriz(MatR: TMByte; N: byte);
var
  i, j: byte;
begin
  for i := 1 to N do
  begin
    for j := 1 to N do
        write(MatR[i,j]:4);
    writeln();
  end;
end;

function determinarSiEsReflexiva(MatR: TMByte; N: byte): boolean;
var
  i: byte;
begin
  i := 1;
  while (i <= N) and (MatR[i,i] = 1) do
        i := i + 1;
  if (i <= N) then
    determinarSiEsReflexiva := false
  else
    determinarSiEsReflexiva := true;
end;

function determinarSiEsSimetrica(MatR: TMByte; N: byte): boolean;
var
  i, J: byte;
  esSimetrica: boolean;
begin
  esSimetrica := true;
  i := 1;
  while (i <= N) and esSimetrica do
  begin
    j := i + 1;
    while (j <= N) and esSimetrica do
    begin
      if MatR[i,j] <> MatR[j,i] then
        esSimetrica := false
      else
          j := j + 1;
    end;
    i := i + 1;
  end;
  determinarSiEsSimetrica := esSimetrica;
end;

var
  VEnteros: TVByte;
  MatR: TMByte;
  N: byte;

begin
  leerConjuntoEnteros(VEnteros, N);
  generarMatrizRelacionDivisibilidad(MatR, VEnteros, N);
  writeln;
  writeln('=== Matriz de la relacion ===');
  escribirMatriz(MatR, N);
  writeln;
  if determinarSiEsReflexiva(MatR, N) then
     writeln('R es reflexiva')
  else
    writeln('R no es reflexiva');
  writeln;
  if determinarSiEsSimetrica(MatR, N) then
     writeln('R es simetrica')
  else
    writeln('R no es simetrica');
  readln();
end.

