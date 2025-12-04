program ejercicio6;

const
  maxElem = 100;
  maxDim = 50;

type
  TRegElemento = record
    i, j: byte;
    valor: integer;
  end;

  TVTRegElemento = array[1..maxElem] of TRegElemento;
  TMInteger = array[1..maxDim, 1..maxDim] of integer;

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

  procedure escribirMatriz(matrizRala: TMInteger; dim: byte);
  var
    i, j: byte;
  begin
    for i := 1 to dim do
    begin
      for j := 1 to dim do
          write(matrizRala[i,j]:4);
      writeln;
    end;
  end;

  procedure generaMatrizRala(VElementos: TVTRegElemento; cantElem, dim: byte; var matrizRala: TMInteger);
  var
    i, j: byte;
  begin
    for i := 1 to dim  do         //hacer funcion
      for j := 1 to dim do
          matrizRala[i,j] := 0;
    for i := 1 to cantElem do
      matrizRala[VElementos[i].i, VElementos[i].j] := VElementos[i].valor;
  end;

  procedure sumaMatrices(matrizRala1, matrizRala2: TMInteger; dim: byte; var matrizSuma: TMInteger);
  var
    i, j: byte;
  begin
    for i := 1 to dim do
        for j := 1 to dim do
            matrizSuma[i,j] := matrizRala1[i,j] + matrizRala2[i,j];
  end;

  var
    VElementos1, VElementos2: TVTRegElemento;
    cantElem1, cantElem2, dim: byte;
    matrizRala1, matrizRala2, matrizSuma: TMInteger;

begin
  write('Ingrese dimension de la matriz: ');
  readln(dim);
  writeln;
  cargarElementosNoNulos(VElementos1, cantElem1);
  generaMatrizRala(VElementos1, cantElem1, dim, matrizRala1);
  escribirMatriz(matrizRala1, dim);
  writeln;
  cargarElementosNoNulos(VElementos2, cantElem2);
  generaMatrizRala(VElementos2, cantElem2, dim, matrizRala2);
  escribirMatriz(matrizRala2, dim);
  writeln;
  sumaMatrices(matrizRala1, matrizRala2, dim, matrizSuma);
  writeln('==> Matriz Suma');
  escribirMatriz(matrizSuma, dim);
  readln;
end.

