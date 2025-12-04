program ejercicio12;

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

function SumaElementosFila(mat: TMInteger; i, j: byte): integer;
begin
  if j = 0 then
     sumaElementosFila := 0
  else
      if i = j then
         sumaElementosFila := sumaElementosFila(mat, i, j - 1)
      else
        sumaElementosFila := mat[i,j] + sumaElementosFila(mat, i, j - 1);
end;

//Verifica si se cumple la condicion.
function cumple(mat: TMInteger; i, N: byte): boolean;
begin
  if i = 0 then
     cumple := true
  else
    begin
      if mat[i,i] > sumaElementosFila(mat, i, N) then
         cumple := cumple(mat, i - 1, N)
      else
        cumple := false;
    end;
end;

var
  mat: TMInteger;
  N: byte;

begin
  cargarMatriz(mat, N);
  writeln;
  mostrarMatriz(mat, N);
  writeln;
  writeln('==> La matriz cumple la condicion: ', cumple(mat, N, N, N));
  readln();
end.


