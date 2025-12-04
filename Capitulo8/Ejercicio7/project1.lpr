program project1;

const
  max=50;
type
  TMInteger=array[1..max,1..max] of integer;

procedure LeerMatriz(var matriz: TMInteger; var N: byte);
var
  i,j: byte;
begin
  write('Ingrese dimension de la matriz cuadrada: ');
  readln(N);
  for i := 1 to N do
  begin
    for j := 1 to N do
    begin
      write('Ingrese el valor para la posicion [', i, ',', j, ']: ');
      readln(matriz[i, j]);  // Usar readln para capturar cada valor de la matriz
    end;
  end;
end;

procedure escribirMatriz(matriz: TMInteger; N: byte);
var
  i, j: byte;
begin
  for i := 1 to N do
  begin
    for j := 1 to N do
        write(matriz[i,j]:4, ' ');
    writeln;
  end;
end;

function minimoMatrizCuadrada(matriz: TMInteger; i, j, N: byte): integer;
var
  minimoRestante: integer;   //Representa el minimo de los elementos restantes de la matriz.
begin
  if (i = 1) and (j = 1) then
     minimoMatrizCuadrada := matriz[i,j]
  else
    begin
      if j > 1 then
         minimoRestante := minimoMatrizCuadrada(matriz, i, j - 1 , N)
      else
        minimoRestante := minimoMatrizCuadrada(matriz, i - 1, N, N);
      if matriz[i,j] < minimoRestante then
         minimoMatrizCuadrada := matriz[i,j]
      else
        minimoMatrizCuadrada := minimoRestante;
    end;
end;

var
  matriz: TMInteger;
  N: byte;

begin
  leerMatriz(matriz, N);
  writeln('==> Matriz cuadrada cargada');
  escribirMatriz(matriz, N);
  writeln;
  writeln('==> Minimo de la matriz cuadrada: ', minimoMatrizCuadrada(matriz, N, N, N));
  readln();
end.

