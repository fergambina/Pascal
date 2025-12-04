program ejercicio6;

const
  max = 100;

type
  TMWord = array[1..max, 1..max] of word;

procedure generarCuadradoMagico(var mat: TMWord; var N: byte);
var
  i, j, k: byte;
begin
  write('Ingrese cantidad de dimensiones: ');
  readln(N);
  i := 1;
  j := (N + 1) div 2;
  for k := 1 to N*N do
  begin
    mat[i,j] := k;
    //Determino la posicion donde debo colocar el siguiente numero.
    if k mod N = 0 then
       i := i + 1
    else
      begin
        if i = 1 then
           i := N
        else
          i := i - 1;
        if j = N then
           j := 1
        else
          j := j + 1;
      end;
  end;
end;

function esUnCuadradoMagico(mat: TMWord; N: byte): boolean;
var
  i, j, k: byte;
  cuadradoMagico: boolean;
begin
  cuadradoMagico := true;
  if odd(N) then
  begin
    i := 1;
    j := (N + 1) div 2;
    k := 1;
    while (k <= N*N) and cuadradoMagico do
    begin
       if mat[i,j] <> k then
          cuadradoMagico := false;
       if (k mod N) = 0 then
          i := i + 1
       else
       begin
          if i = 1 then
             i := N
          else
            i := i - 1;
          if j = N then
             j := 1
          else
            j := j + 1;
       end; //Fin del if
       k := k + 1;
    end; //Fin del while
  end
  else
      cuadradoMagico := false;
  esUnCuadradoMagico := cuadradoMagico;
end;

procedure escribirMatriz(mat: TMWord; N: byte);
var
  i, j: byte;
begin
  for i := 1 to N do
  begin
    for j := 1 to N do
        write(mat[i,j]:4);
    writeln();
  end;
end;

var
  mat: TMWord;
  N: byte;

begin
  generarCuadradoMagico(mat, N);
  escribirMatriz(mat, N);
  if esUnCuadradoMagico(mat, N) then
     writeln('La matriz es un cuadrado magico')
  else
      writeln('La matriz no es un cuadrado magico');
  readln();
end.

