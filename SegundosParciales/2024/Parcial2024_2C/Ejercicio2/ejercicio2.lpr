program ejercicio2;

const
  max = 50;

type
  TMInteger = array[1..max, 1..max] of integer;

procedure cargarMatriz(var mat: TMInteger; var N: byte);
var
  i, j: byte;
begin
  write('Ingrese dimesion de la matriz cuadrada: ');
  readln(N);
  writeln;
  for i := 1 to N do
  begin
      for j := 1 to N do
      begin
          write('Ingrese el elemento [', i, ', ', j, '] de la matriz cuadrada: ');
          readln(mat[i,j]);
      end;
  end;
end;

procedure mostrarMatriz(mat: TMInteger; N: byte);
var
  i, j: byte;
begin
  for i := 1 to N do
  begin
      for j := 1 to N do
          write(mat[i,j]:4, ' ');
      writeln;
  end;
end;

function suma(mat: TMInteger; i, j, N: byte): integer;
begin
  if i = 0 then
     suma := 0
  else
    if (j - i = 1) then
       if (mat[i,j] > 0) and (mat[i,j] = mat[j,i]) then
          suma := mat[i,j] + suma(mat, i - 1, N, N)
       else
         suma := suma(mat, i - 1, N, N)
    else
      if (mat[i,j] > 0) and (mat[i,j] = mat[j,i]) then
            suma := mat[i,j] + suma(mat, i, j - 1, N)
      else
        suma := suma(mat, i, j - 1, N);
end;

var
  mat: TMInteger;
  N: byte;

begin
  cargarMatriz(mat, N);
  writeln;
  mostrarMatriz(mat, N);
  writeln;
  writeln('==> Suma de aquellos elementos elementos positivos del triangulo superior que son iguales a su simetrico: ', suma(mat, N-1, N, N));
  readln();
end.

