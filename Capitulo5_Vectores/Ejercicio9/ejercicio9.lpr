program ejercicio9;

const
  maxElem = 100;

type
  TV = array[1..maxElem] of integer;

procedure leerEnterosAscendenteArch(var vec: TV; var N: byte);
var
  actual, anterior: integer;
  arch: text;
begin
  assign(arch,'datos.txt');
  reset(arch);
  N := 0;
  anterior := -9999;
  while not eof (arch) do
  begin
    read(arch, actual);
    if actual > anterior then
       begin
         N := N + 1;
         vec[N] := actual;
         anterior := actual;  //Solo actualiza el valor de anterior si el actual es mayor que el ultimo anterior.
       end;
  end;
end;

procedure generarVectorMultiplos(vec1: TV; N: byte; var vecMultiplos: TV);
var
  i: byte;
begin
  vecMultiplos := vec1;
  for i := 1 to N div 2 do
  begin
    if (vec1[N-i+1] MOD vec1[i] <> 0) then
       begin
         vecMultiplos[N-i+1] := 0;
         vecMultiplos[i] := 0;
       end;
  end;
end;

procedure escribirVector(vec: TV; N: byte);
var
  i: byte;
begin
  for i:= 1 to N do
      write(vec[i], ' ');
  writeln();
end;

var
  vec, vectorMultiplos: TV;
  N: byte;

begin
  leerEnterosAscendenteArch(vec,N);
  writeln('Vector de enteros ascendente: ');
  escribirVector(vec,N);
  generarVectorMultiplos(vec,N,vectorMultiplos);
  writeln('Vector multiplos: ');
  escribirVector(vectorMultiplos,N);
  readln();
end.

