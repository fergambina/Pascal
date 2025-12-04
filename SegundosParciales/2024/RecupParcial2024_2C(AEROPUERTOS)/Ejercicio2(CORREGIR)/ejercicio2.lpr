{Dada una matriz de NXM numeros naturales, obtener el indice de la fila que contiene el mayor elemento impar
en columnas pares. Si hay mas de uno elegir el primero. Si ningun elemento cumple, devolver cero}

program ejercicio2;

const
  max = 50;

type
  TMInteger = array[1..max, 1..max] of integer;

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

  procedure mostrarMatriz(mat: TMInteger; N, M: byte);
  var
    i, j: byte;
  begin
    for i := 1 to N do
    begin
        for j := 1 to M do
            write(mat[i,j]:4);
        writeln;
    end;
  end;

function BuscaIndiceFilaMayorImpar(mat: TMInteger; i, j, M: byte; maxValor: integer; filaMax: byte): byte;
begin
  if i = 0 then
  begin
    if maxValor = -1 then
      BuscaIndiceFilaMayorImpar := 0
    else
      BuscaIndiceFilaMayorImpar := filaMax;
  end
  else
  begin
    if (j mod 2 = 0) and (mat[i,j] mod 2 <> 0) and (mat[i,j] > maxValor) then
    begin
      maxValor := mat[i,j];
      filaMax := i;
    end;
    if  j > 1 then
       BuscaIndiceFilaMayorImpar(mat, i, j - 1, M, maxValor, filaMax)
    else
       BuscaIndiceFilaMayorImpar(mat, i - 1, M, M, maxValor, filaMax)
  end;
end;

var
  mat: TMInteger;
  N, M, filaMax: byte;
  maxValor: integer;

begin
  cargarMatriz(mat, N, M);
  mostrarMatriz(mat, N, M);
  maxValor := -1;
  filaMax := 0;
  writeln('==> indice de la fila que contiene el mayor elemento impar en columnas pares: ', BuscaIndiceFilaMayorImpar(mat, N, M, M, maxValor, filaMax));
  readln();
end.

