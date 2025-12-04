program ejercicio4;

const
  maxElem = 100;

type
  TVector = array[1..maxElem] of real;

procedure leerVector(var vector: TVector; var N: byte);
var
  arch: text;
begin
  assign(arch,'numeros.txt');
  reset(arch);
  N := 0;
  while not eof(arch) do
  begin
    N := N + 1;
    readln(arch, vector[N]);   //Es necsario crear una variable num para leer desde archivo y despues pasarla al arreglo?
  end;
  close(arch);
end;

procedure eliminarCeros(vector: TVector; N: byte; var vectorCompactado: TVector; var K: byte);
var
  i: byte;
begin
  K := 0;
  for i := 1 to N do
      if vector[i] <> 0 then
         begin
           K := K + 1;
           vectorCompactado[K] := vector[i];
         end;
end;

procedure escribirVector(vector: TVector; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
      write(vector[i]:8:2, ' ');
end;

var
  vector, vectorCompactado: TVector;
  N, K: byte;

begin
  leerVector(vector,N);
  if N > 0 then
     begin
       writeln('Vector orginal: ');
       escribirVector(vector,N);
       writeln();
       eliminarCeros(vector,N,vectorCompactado,K);
       writeln('Vector compactado (elimina ceros): ');
       escribirVector(vectorCompactado,K);
     end
  else
      writeln('El vector esta vacio.');
  readln();
end.

