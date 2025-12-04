program ejercicio5;

const
  maxElem = 100;
  maxFilas = 50;
  maxColumnas = 50;

type
  TRegElemento = record
    i, j: byte;
    valor: integer;
  end;

  TVTRegElemento = array[1..maxElem] of TRegElemento;
  TMInteger = array[1..maxFilas, 1..maxColumnas] of integer;

  procedure cargarElementosNoNulos(var VElementos: TVTRegElemento; var cantElem: byte);
  var
    i: byte;
  begin
    write('Ingrese cantidad de elementos no nulos: ');
    readln(cantElem);
    for i := 1 to cantElem do
    begin
      write('Ingrese fila: ');
      readln(VElementos[i].i);
      write('Ingrese columna: ');
      readln(VElementos[i].j);
      write('Ingrese valor: ');
      readln(VElementos[i].valor);
    end;
  end;

  procedure generaMatrizRala(VElementos: TVTRegElemento; cantElem, N, M: byte; var matrizRala: TMInteger);
  var
    i, j: byte;
  begin
    for i := 1 to N do
      for j := 1 to M do
          matrizRala[i,j] := 0;
    for i := 1 to cantElem do
      matrizRala[VElementos[i].i, VElementos[i].j] := VElementos[i].valor;
  end;

  procedure escribirMatriz(matrizRala: TMInteger; N, M: byte);
  var
    i, j: byte;
  begin
    for i := 1 to N do
    begin
      for j := 1 to M do
          write(matrizRala[i,j]:4);
      writeln;
    end;
  end;


  //Mejorar recorro los elementos arriba de la diag principal o los que estan por debajo
  procedure obtenerTraspuesta(var matrizRala: TMInteger; N, M: byte);
  var
    i, j: byte;
    aux: integer;
  begin
    for i := 1 to N - 1 do
    begin
      for j := i + 1 to M do
          if (matrizRala[i,j] <> 0) or (matrizRala[j,i] <> 0) then
             begin
               aux := matrizRala[i,j];
               matrizRala[i,j] := matrizRala[j,i];
               matrizRala[j,i] := aux;
             end;
    end;
  end;

var
  N, M, cantElem: byte;
  VElementos: TVTRegElemento;
  matrizRala: TMInteger;

begin
  repeat
    write('Ingrese N: ');
    readln(N);
  until (N > 0) and (N <= 50);
  repeat
    write('Ingrese M: ');
    readln(M);
  until (M > 0) and (M <= 50);
  cargarElementosNoNulos(VElementos, cantElem);
  generaMatrizRala(VElementos, cantElem, N, M, matrizRala);
  escribirMatriz(matrizRala, N, M);
  readln();
  if N = M then
  begin
     obtenerTraspuesta(matrizRala, N, M);
     escribirMatriz(matrizRala, N, M);
  end;
  readln();
end.

