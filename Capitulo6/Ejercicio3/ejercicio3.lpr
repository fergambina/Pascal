program ejercicio3;

const
  maxFilas = 20;
  maxColumnas = 20;

type
  TMInt = array[1..maxFilas, 1..maxColumnas] of integer;
  TVInt = array[1..maxColumnas] of integer;

procedure cargarMatriz(var mat: TMInt; var N, Y: byte);
var
  arch: text;
  linea: TVInt;
  j: byte;
begin
  assign(arch, 'numeros.txt');
  reset(arch);
  N := 0;
  readln(arch, Y);
  while not eof (arch) do
  begin
    //Guardo linea de numeros en un vector
    for j := 1 to Y do
        read(arch, linea[j]);
    //Si se cumple la condicion guardo la linea en la fila correspondiente de la matriz.
    if (linea[1] <> 0) and (linea[Y] mod linea[1] = 0) then
    begin
      N := N + 1;
      for j := 1 to Y do
         mat[N,j] := linea[j];
    end;
    readln(arch);
  end;
  close(arch);
end;

procedure escribirMatriz(mat: TMInt; N, Y: byte);
var
  i, j: byte;
begin
  for i := 1 to N do
  begin
    for j := 1 to Y do
        write(mat[i,j]:4);
    writeln();
  end;
end;

var
  mat: TMInt;
  N, Y: byte;

begin
  cargarMatriz(mat, N, Y);
  escribirMatriz(mat, N, Y);
  readln();
end.

