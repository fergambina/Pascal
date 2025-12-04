program ejercicio6;

const
  maxElem = 50;

type
  TVReal = array[1..maxElem] of real;

procedure leerTVReal(var A: TVReal; var N: byte);
var
  i: byte;
begin
  repeat
    write('Ingrese cantidad de elementos del vector: ');
    readln(N);
  until (N <= maxElem);
  for i := 1 to N do
      begin
        write('Ingrese el elemento ', i, ' de ', N, ' : ');
        readln(A[i]);
      end;
end;

procedure escribirTVReal(A: TVReal; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
      write(A[i]:5:2, ' ');
end;


//a) considerando el arreglo desordenado, una búsqueda lineal recursiva.  A = (1, 3, 2) X = 3
function obtenerPosElemento(A: TVReal; N: byte; X: real): byte;
begin
  if N = 0 then   //Se llego al final del arreglo por lo cual no se encontro X.
     obtenerPosElemento := 0
  else
    begin
      if A[N] = X then
         obtenerPosElemento := N
      else
        obtenerPosElemento := obtenerPosElemento(A, N - 1, X);
    end;
end;

//b) para un arreglo ordenado en forma ascendente, una búsqueda binaria recursiva
function obtenerPosElementoVectorOrd(A: TVReal; N, pri, ult: byte; X: real): byte;
var
 medio: byte;
begin
  if pri > ult then
     obtenerPosElementoVectorOrd := 0
  else
    medio := (pri + ult) div 2;
    if A[medio] = X then
       obtenerPosElementoVectorOrd := medio
    else
      if X > A[medio] then
         obtenerPosElementoVectorOrd := obtenerPosElementoVectorOrd(A, N, medio + 1, ult, X)
      else
         obtenerPosElementoVectorOrd := obtenerPosElementoVectorOrd(A, N, pri, medio - 1, X)

end;

var
  A: TVReal;
  N, pri, ult: byte;
  X: real;

begin
  leerTVReal(A, N);
  writeln('==> Vector cargado');
  escribirTVReal(A, N);
  writeln;
  write('Ingrese X: ');
  readln(X);
  writeln('==> Posicion del elemento ', X:5:2, ' o cero si no lo encontro: ', obtenerPosElemento(A, N, X));
  //PARA PROBAR FUNCION B) EL ARREGLO DEBE ESTAAR ORDENADO
  leerTVReal(A, N);
  writeln('==> Vector cargado');
  escribirTVReal(A, N);
  writeln;
  write('Ingrese X: ');
  readln(X);
  pri := 1;
  ult := N;
  writeln('==> Posicion del elemento ', X:5:2, ' o cero si no lo encontro: ', obtenerPosElementoVectorOrd(A, N, pri, ult, X));
  readln();
end.

