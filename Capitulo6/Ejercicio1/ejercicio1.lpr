{
Leer desde un archivo una matriz de NxM elementos enteros, (N y M se encuentran en la primera
línea del archivo y luego en las restantes N líneas vienen los M elementos). Se pide:
a) Generar un arreglo con el máximo de cada fila y mostrarlo.
b) Generar un arreglo con la suma de los impares de cada columna, no generar elemento si la
columna no tiene impares.
c) Dada una columna X, ingresada por el usuario, hallar el promedio de sus elementos.
}

program ejercicio1;

const
  maxFilas = 50;
  maxColumnas = 50;

type
  TMInteger = array[1..maxFilas, 1..maxColumnas] of integer;
  TVInteger = array[1..maxFilas] of integer;

procedure leerMatriz(var matriz: TMInteger; var N, M: byte);
var
  arch: text;
  i, j: byte;
begin
  assign(arch, 'datos.txt');
  reset(arch);
  if not eof (arch) then
     read(arch, N, M);
  readln(arch);
  i := 0;
  while (not eof (arch)) and ((i < N)) do      //Usar while o for? Se puede usar un for pero en los examenes puede que haya que verificar si se llega a fin de archivo o no.
  begin
       i := i + 1;                 //Cargo elementos mientras no haya cargado la ultima fila y no se haya acabado el archivo.
       for j := 1 to M do
           read(arch, matriz[i,j]);
       readln(arch);
  end;
  close(arch);
end;

function maxFila(matriz: TMInteger; i, M: byte): integer;
var
  j: byte;
  max: word;
begin
  max := matriz[i,1];
  for j := 2 to M do
      if max < matriz[i,j] then
         max := matriz[i,j];
  maxFila := max;
end;

procedure vectorMaximos(matriz: TMInteger; N, M: byte; var vector: TVInteger);
var
  i: byte;
begin
   for i := 1 to N do
       vector[i] := maxFila(matriz, i, M);

end;

procedure vectorImparesXColumna(matriz: TMInteger; N, M: byte; var vector: TVInteger; var K: byte);
var
  j, i: byte;
  sumaImpares: integer;
begin
  for j := 1 to M do
  begin
       sumaImpares := 0;
       for i := 1 to N do
           if odd(matriz[i,j]) then
              sumaImpares := sumaImpares + matriz[i,j];
       if sumaImpares > 0 then
       begin
         K := K + 1;
         vector[K] := sumaImpares;
       end;
  end;
end;

procedure escribirMatriz(matriz: TMInteger; N, M: byte);
var
  i, j: byte;
begin
  for i := 1 to N do
      begin
        for j := 1 to M do
            write(matriz[i,j]:4);
        writeln();
      end;
end;

procedure escribirVectorVertical(vector: TVInteger; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
  begin
    writeln(vector[i]);
    writeln();
  end;
end;

procedure escribirVectorHorizontal(vector: TVInteger; M: byte);
var
  j: byte;
begin
  for j := 1 to M do
      write(vector[j]:4);
  writeln();
end;

function promedioPorColumna(matriz: TMInteger; N, j: byte): real;
var
  i: byte;
  suma: integer;
begin
  suma := 0;
  for i := 1 to N do
      suma := suma + matriz[i,j];
  if N > 0 then
     promedioPorColumna := suma / N
  else
    promedioPorColumna := 0;
end;

var
  matriz: TMInteger;
  vectorMax, vectorImpares: TVInteger;
  N, M, K, columna: byte;

begin
  leerMatriz(matriz, N, M);
  escribirMatriz(matriz, N, M);
  writeln();
  vectorMaximos(matriz, N, M, vectorMax);
  escribirVectorVertical(vectorMax, N);
  writeln();
  vectorImparesXColumna(matriz, N, M, vectorImpares, K);
  escribirVectorHorizontal(vectorImpares, K);
  writeln();
  repeat
    write('Ingrese columna: ');
    readln(columna);
  until (columna > 0) and (columna <= M);
  writeln('El promedio de los elementos de la columna ', columna, ' es: ', promedioPorColumna(matriz, N, columna):5:2);
  readln();
end.

