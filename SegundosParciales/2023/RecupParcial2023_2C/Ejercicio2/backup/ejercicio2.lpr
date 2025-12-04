{Dada una matriz de numeros naturales Mat de N fila y M columnas, generar un vetor con los maximos de aquellas
columnas en las que todos los elementos sean pares. }

program ejercicio2;

const
  maxFilas = 50;
  maxColumnas = 50;

type
  TMWord = array[1..maxFilas, 1..maxColumnas] of word;
  TVWord = array[1..maxColumnas] of word;

procedure cargarMatriz(var mat: TMWord; var N, M: byte);
var
  i, j: integer;
begin
  write('Ingrese cantidad de filas: ');
  readln(N);
  writeln('Ingrese cantidad de columnas: ');
  readln(M);
  for i := 1 to N do
    for j := 1 to M do
    begin
      write('Elemento [', i, ',', j, ']: ');
      readln(mat[i, j]);
    end;
end;

procedure mostrarMatriz(mat: TMWord; N, M: byte);
var
  i, j: integer;
begin
  writeln('--- Matriz ---');
  for i := 1 to N do
  begin
    for j := 1 to M do
      write(mat[i, j]:4);
    writeln;
  end;
end;

procedure mostrarVector(vec: TVWord; K: byte);
var
  i: integer;
begin
  writeln('--- Vector de máximos ---');
  if K = 0 then
    writeln('No hay columnas con todos sus elementos pares.')
  else
    for i := 1 to K do
      write(vec[i], ' ');
  writeln;
end;


  function esColumnaPar(mat: TMWord; i, j: byte): boolean;
  begin
    if i = 0 then
       esColumnaPar := true
    else
    begin
      if mat[i,j] mod 2 = 0 then
         esColumnaPar := esColumnaPar(mat, i - 1, j)
      else
          esColumnaPar := false;
    end;
  end;

function maxColumna(mat: TMWord; i, j: byte): word;
var
  maxRestante: word;
begin
  if i = 1 then
     maxColumna := mat[i,j]
  else
  begin
    maxRestante := maxColumna(mat, i - 1, j);
    if mat[i,j] > maxRestante then
       maxColumna := mat[i,j]
    else
        maxColumna := maxRestante;
  end;
end;

procedure generarVector(mat: TMWord; N, j: byte; var vec: TVWord; var K: byte);
begin
  if j > 0 then
  begin
    if esColumnaPar(mat, N, j) then
    begin
      K := K + 1;
      vec[K] := maxColumna(mat, N, j)
    end;
    generarVector(mat, N, j - 1, vec, K);
  end;
end;

var
  mat: TMWord;
  N, M, K: byte;
  vec: TVWord;


begin
  cargarMatriz(mat, N, M);
  mostrarMatriz(mat, N, M);
  writeln;
  generarVector(mat, N, M, vec, K);
  mostrarVector(vec, K);
  readln;
end.

