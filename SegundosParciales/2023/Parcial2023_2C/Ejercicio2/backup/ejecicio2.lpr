program ejecicio2;

const
  maxFilas = 50;
  maxColumnas = 50;

type
  TMInteger = array[1..maxFilas, 1..maxColumnas] of integer;
  TVInteger = array[1..maxFilas] of integer;

procedure cargarArreglo(var vec: TVInteger; var N: byte);
var
  arch: text;
begin
  assign(arch, 'numeros.txt');
  reset(arch);
  N := 0 ;
  while not eof(arch) do
  begin
    N := N + 1;
    readln(arch, vec[N]);
  end;
  close(arch);
end;

procedure cargarMatriz(var mat: TMInteger; N: byte; var M: byte);
var
  arch: text;
  i, j: byte;
begin
  assign(arch, 'numeros2.txt');
  reset(arch);
  readln(arch, M);
  for i := 1 to N do
  begin
      for j := 1 to M do
          read(arch, mat[i,j]);
      readln(arch);
  end;
  close(arch);
end;

function filaCumple(mat: TMInteger; vec: TVInteger; i, M: byte): boolean;
begin
  if M = 0 then
     filaCumple := true
  else
    if (vec[i]<> 0) and (mat[i,M] mod vec[i] = 0) then
       filaCumple := filaCumple(mat, vec, i, M - 1)
    else
      begin
      writeln('Fila ', i, ', columna ', M, ' --> ', mat[i,M], ' NO es divisible por ', vec[i]);
      filaCumple := false;
    end;
end;

function cantFilasCumplen(mat: TMInteger; vec: TVInteger; i, M: byte): byte;
begin
  if i = 0 then
     cantFilasCumplen := 0
  else
    begin
      if filaCumple(mat, vec, i, M) then
         cantFilasCumplen := 1 + cantFilasCumplen(mat, vec, i - 1, M)
      else
        cantFilasCumplen := cantFilasCumplen(mat, vec, i - 1, M);
    end;
end;

procedure mostrarDatos(vec: TVInteger; mat: TMInteger; N, M: byte);
var
  i, j: byte;
begin
  writeln('=== Vector ===');
  for i := 1 to N do
    writeln('vec[', i, '] = ', vec[i]);

  writeln;
  writeln('=== Matriz ===');
  for i := 1 to N do
  begin
    write('Fila ', i, ': ');
    for j := 1 to M do
      write(mat[i, j]:5);  // :5 para que quede prolijo
    writeln;
  end;
end;



var
  vec: TVInteger;
  mat: TMInteger;
  N, M: byte;



begin
  cargarArreglo(vec, N);
  cargarMatriz(mat, N, M);
  mostrarDatos(vec, mat, N, M);
  writeln('==> Cantidad de filas que cumplen la condicion: ', cantFilasCumplen(mat, vec, N, M));
  readln;
end.

