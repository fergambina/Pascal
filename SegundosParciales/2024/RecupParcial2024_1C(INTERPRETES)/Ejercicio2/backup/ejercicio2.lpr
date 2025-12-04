program ejercicio2;

const
  max = 50;

type
  TMWord = array[1..max, 1..max] of word;

procedure cargarMatriz(var mat: TMWord; var N: byte);
var
  i, j: byte;
  arch: text;
begin
  assign(arch, 'numeros.txt');
  reset(arch);
  readln(arch, N);
  for i := 1 to N do
  begin
      for j := 1 to N do
          read(arch, mat[i,j]);
      readln(arch);
  end;
  close(arch);
end;

procedure calcularSumaYCantidad(mat: TMWord; i, j, N: byte; var suma, cantidad: word);
begin
  if i > 0 then
  begin
    if j >= i then
    begin
      suma := suma + mat[i,j];
      cantidad := cantidad + 1;
      calcularSumaYCantidad(mat, i, j - 1, N, suma, cantidad);
    end
    else
        calcularSumaYCantidad(mat, i - 1, N, N, suma, cantidad);
  end;
end;

function columnaCumple(mat: TMWord; j, N: byte; prom: real): boolean;
begin
  if N = 0 then
     columnaCumple := false
  else
    begin
      if mat[N,j] > prom then
         columnaCumple := true
      else
        columnaCumple := columnaCumple(mat, j, N - 1, prom);
    end;
end;


//Cuenta cuantas columnas cumple la condicion
function cantColumnas(mat: TMWord; j, N: byte; prom: real): byte;
begin
  if j = 0 then
     cantColumnas := 0
  else
    begin
      if columnaCumple(mat, j, N, prom) then
         cantColumnas := 1 + cantColumnas(mat, j - 1, N, prom)
      else
        cantColumnas := cantColumnas(mat, j - 1, N, prom);
    end;
end;

procedure mostrarMatriz(mat: TMWord; N: byte);
var
  i, j: byte;
begin
  for i := 1 to N do
  begin
      for j := 1 to N do
          write(mat[i,j]:4);
      writeln;
  end;
end;

var
  mat: TMWord;
  N: byte;
  suma, cantidad: word;
  prom: real;

begin
  suma := 0;
  cantidad := 0;
  cargarMatriz(mat, N);
  mostrarMatriz(mat, N);
  suma := 0;
  cantidad := 0;
  calcularSumaYCantidad(mat, N, N, N, suma, cantidad);
  prom := suma / cantidad;
  writeln(prom:5:2);
  writeln(cantColumnas(mat, N, N, prom));
  readln;
end.

