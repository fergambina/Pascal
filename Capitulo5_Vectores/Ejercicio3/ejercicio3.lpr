program ejercicio3;

const
  maxElem = 100;

type
  TVector = array[1..maxElem] of real;

procedure leerVector(var vector: TVector; var N: byte);
var
  i: byte;
begin
  repeat
    write('Ingrese cantidad de elementos del vector (N<=100): ');
    readln(N);
  until (N <= 100);
  for i := 1 to N do
      begin
        write('Ingrese el elemento ', i, ' de ', N, ' : ');
        readln(vector[i]);
      end;
end;

procedure cambiarPorCero(var vector: TVector; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
      vector[i] := 0;
end;

procedure escribirVector(vector: TVector; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
      write(vector[i]:8:2, ' ');
end;

var
  vector: TVector;
  N: byte;

begin
  leerVector(vector,N);
  if N > 0 then
     begin
       write('Vector original: ');
       escribirVector(vector,N);
       writeln();
       cambiarPorCero(vector,N);
       write('Vector modificado: ');
       escribirVector(vector,N);
       writeln();
     end
  else
      writeln('El vector esta vacio.');
  readln();
end.

