{Dada una matriz de N*M enteros, generar un vector V con la posicion del minimo de cada fila considerando solo
aquellas filas en las que la suma de sus elementos sea positiva}

program ejercicio2;

const
  maxFilas = 50;
  maxColumnas = 50;

type
  TMInteger = array[1..maxFilas, 1..maxColumnas] of integer;
  TVInteger = array[1..maxFilas] of integer;

procedure cargarMatriz(var mat: TMInteger; var N, M: byte);
var
  arch: text;
  i, j: byte;
begin
  assign(arch, 'numeros.txt');
  reset(arch);
  readln(arch, N, M);
  for i := 1 to N do
  begin
    for j := 1 to M do
        read(arch, mat[i,j]);
    readln(arch);
  end;
  close(arch);
end;

function sumaElementosFila(mat: TMInteger; i, M: byte): integer;
begin
  if M = 0 then
     sumaElementosFila := 0
  else
    begin
      sumaElementosFila := mat[i,M] + sumaElementosFila(mat, i, M - 1);
    end;
end;

function obtenerPosMinElemento(mat: TMInteger; i, M: byte): byte;
var
  posMinElementoResto: byte;
begin
  if M = 1 then
     obtenerPosMinElemento := M
  else
    begin
      posMinElementoResto := obtenerPosMinElemento(mat, i, M - 1);
      if mat[i,M] < mat[i, posMinElementoResto] then
         obtenerPosMinElemento := M
      else
        obtenerPosMinElemento := posMinElementoResto;
    end;
end;

procedure mostrarMatriz(mat: TMInteger; N, M: byte);
var
  i, j: byte;
begin
  writeln('Matriz cargada:');
  for i := 1 to N do
  begin
    for j := 1 to M do
      write(mat[i, j]:5);  // Espaciado para mejor formato
    writeln;
  end;
  writeln;
end;


procedure generarVector(mat: TMInteger; i, M: byte; var vec: TVInteger; var K: byte);
begin
  if i > 0 then
  begin
    if sumaElementosFila(mat, i, M) > 0 then
    begin
      K := K + 1;
      vec[K] := obtenerPosMinElemento(mat, i, M);
    end;
    generarVector(mat, i - 1, M, vec, K);
  end;
end;

procedure mostrarVectorInvertido(vec: TVInteger; K: byte);
var
  i: byte;
begin
  writeln('Posiciones del mínimo de las filas con suma positiva (de último a primero):');
  for i := K downto 1 do
    writeln('Fila ', i, ': Columna ', vec[i]);
end;



var
  mat: TMInteger;
  vec: TVInteger;
  N, M, K: byte;

begin
  K := 0;
  cargarMatriz(mat, N, M);
  mostrarMatriz(mat, N, M);
  readln;
  generarVector(mat, N, M, vec, K);
  mostrarVectorInvertido(vec, K);
  readln;
end.

