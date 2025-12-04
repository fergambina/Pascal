program ejercicio5;

const
  maxElem = 100;

type
  TVector = array[1..maxElem] of integer;

procedure leerVector(var vector: TVector; var N: byte);
var
  arch: text;
begin
  N := 0;
  assign(arch,'numeros.txt');
  reset(arch);
  while not eof(arch) do
  begin
    N := N + 1;
    readln(arch, vector[N]);
  end;
  close(arch);
end;

function maximoElemento(vector: TVector; N: byte): integer;
var
  i: byte;
  max: integer;
begin
  i := 1;
  max := vector[i];
  for i := 2 to N do
      if vector[i] > max then
         max := vector[i];
  maximoElemento := max;
end;

procedure vectorNumerosDivisores(var vector: TVector; var N: byte; num: integer);
var
  i: byte;
begin
  N := 0;
  for i := 1 to num do
      if i mod num = 0 then
         begin
           N := N + 1;
           vector[N] := i;
         end;
end;

function promedioVector(vector: TVector; N: byte): real;
var
  i: byte;
  sum: integer;
begin
  sum := 0;
  for i := 1 to N do
      sum := sum + vector[i];
  promedioVector := sum/N
end;

procedure escribirVector(vector: TVector; N: byte);
var
  i: byte;
begin
  for i:=1 to N do
      write(vector[i], ' ');
end;

var
  vector, vectorNumDivisores: TVector;
  N, K: byte;

begin
  leerVector(vector,N);
  if N > 0 then
     begin
       writeln('Vector: ');
       escribirVector(vector,N);
       writeln();
       vectorNumerosDivisores(vectorNumDivisores,K,maximoElemento(vector,N));
       writeln('Vector de numeros divisiores del maximo: ');
       escribirVector(vectorNumDivisores,K);
       writeln();
       writeln('El promedio de los elementos del vector de numeros divisiores del maximo es: ', promedioVector(vectorNumDivisores,K):8:2);
     end
  else
      writeln('El vector esta vacio.');
  readln();

end.

