program ejercicio4;

const
  maxFilas = 50;
  maxColumnas = 50;

type
  TMInt = array[1..maxFilas, 1..maxColumnas] of integer;

procedure inicializarMatriz(var mat: TMInt);
var
  i, j: byte;
begin
  for i := 1 to maxFilas do
      for j := 1 to maxColumnas do
          mat[i,j] := 0;
end;

procedure cargarElementos(var mat: TMInt; var N, M: byte);
var
  arch: text;
  fila, columna, maxFila, maxColumna: byte;
  dato: integer;
begin
  maxFila := 0;
  maxColumna := 0;
  inicializarMatriz(mat);
  assign(arch, 'numeros.txt');
  reset(arch);
  while not eof (arch) do
  begin
    readln(arch, fila, columna, dato);
    mat[fila,columna] := dato;
    if fila > maxFila then
       maxFila := fila;
    if columna > maxColumna then
       maxColumna := columna;
  end;
  close(arch);
  N := maxFila;
  M := maxColumna;
end;


procedure escribirMatriz(mat: TMInt; N, M: byte);
var
  i, j: byte;
begin
  for i := 1 to N do
  begin
    for j := 1 to M do
        write(mat[i,j]:3);
    writeln();
  end;
end;

function esTriangularInferior(mat: TMInt; N, M: byte): boolean;
var
  i, j: byte;
  sonTodosCeros: boolean;
begin
  sonTodosCeros := true;
  i := 1;
  while (i <= N-1) and (sonTodosCeros) do
  begin
    j := i + 1;
    while (j <= M) and (mat[i,j] = 0) do
          j := j + 1;
   if j > M then
        i := i + 1
   else
     sonTodosCeros := false;
  end;
  esTriangularInferior := sonTodosCeros;
end;

var
  mat: TMInt;
  N, M: byte;

begin
  cargarElementos(mat, N, M);
  escribirMatriz(mat, N, M);
  if N = M then
     if esTriangularInferior(mat, N, M) then
        writeln('La matriz rala es triangular inferior.')
     else
       writeln('La matriz rala no es triangular inferior')
  else
       writeln('No es una matriz cuadrada por lo cual no se puede determinar si es trinagular inferior o no.');
  readln();
end.

