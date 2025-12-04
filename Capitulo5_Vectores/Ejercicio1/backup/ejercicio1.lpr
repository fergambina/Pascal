program ejercicio1;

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

function SumaElementos(vector: TVector; N: byte): real;
var
  suma: real;
  i: byte;
begin
  suma := 0;
  for i := 1 to N do
      suma := suma + vector[i];
  SumaElementos := suma;
end;

procedure escPosPares(vector: TVector; N: byte);
var
  i: byte;
begin
  i := 2;
  while i <= N do
  begin
    write(vector[i]:8:2, ' ');
    i := i + 2;
  end;
end;

function maxElemento(vector: TVector; N: byte): real;
var
  i: byte;
  max: real;
begin
  i := 1;
  max := vector[i];
  for i := 2 to N do
      if vector[i] > max then
         max := vector[i];
  maxElemento := max;
end;

function minElemento(vector: TVector; N: byte): real;
var
  i: byte;
  min: real;
begin
  min := 9999;
  for i := 1 to N do
      if vector[i] < min then
         min := vector[i];
  minElemento := min;
end;

procedure elementosPermutados(vector: TVector; N: byte; var vectorPermutado: TVector);
var
  j: byte;
begin
 for j := 1 to N do
     begin
       vectorPermutado[j] := vector[N];
       N := N - 1;
     end;


end;

procedure escVector(vector: TVector; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
      write(vector[i]:8:2, ' ');
end;

var
  vector, vectorPermutado: TVector;
  N: byte;

begin
  leerVector(vector,N);
  if N > 0 then
     begin
       writeln('La suma de sus elementos es: ', sumaElementos(vector,N):8:2);
       write('Los elementos en las posiciones pares son: ');
       escPosPares(vector,N);
       writeln('El maximo elemento es: ', maxElemento(vector,N):8:2);
       writeln('El minimo elemento es: ', minElemento(vector,N):8:2);
       elementosPermutados(vector,N,vectorPermutado);
       writeln('El arreglo permutado es: ');
       escVector(vectorPermutado,N);
     end
  else
      writeln('El arreglo esta vacio.');
  readln();
end.

