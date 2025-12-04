program ejercicio8;

const
  maxFilas = 50;
  maxColumnas = 50;
type
  TMInteger  =array[1..maxFilas,1..maxColumnas] of integer;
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

procedure escribirMatriz(matriz: TMInteger; N, M: byte);
var
  i, j: byte;
begin
  for i := 1 to N do
  begin
    for j := 1 to M do
        write(matriz[i,j]:4, ' ');
    writeln;
  end;
end;

function maximoDeUnaFila(matriz: TMInteger; i, M: byte): integer;
var
  maxRestantes: integer;
begin
  if M = 1 then
     maximoDeUnaFila := matriz[i,M]
  else
    begin
      maxRestantes := maximoDeUnaFila(matriz, i, M - 1);
      if matriz[i,M] > maxRestantes then
         maximoDeUnaFila := matriz[i,M]
      else
        maximoDeUnaFila := maxRestantes;
    end;
end;

procedure maximosDeCadaFila(matriz: TMInteger; i, M: byte; var maximos: TVInteger);
begin
  if i >= 1 then
  begin
    maximos[i] := maximoDeUnaFila(matriz, i, M);
    maximosDeCadaFila(matriz, i - 1, M, maximos);
  end;
end;

procedure escribirVector(maximos: TVInteger; N: byte);
var
  i: byte;
begin
  writeln('Maximos por fila:');
  for i := 1 to N do
    writeln('Fila ', i, ': ', maximos[i]);
end;

var
  matriz: TMInteger;
  maximos: TVInteger;
  N, M, i: byte;

begin
  leerMatriz(matriz, N, M);
  writeln('Matriz cargada:');
  escribirMatriz(matriz, N, M);

  maximosDeCadaFila(matriz, N, M, maximos);
  escribirVector(maximos, N);

  readln;
end.

