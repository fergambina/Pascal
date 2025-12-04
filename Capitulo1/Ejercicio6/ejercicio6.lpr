program ejercicio6;

var
  N: integer;

begin
  write('Ingrese un numero entero de mas de 3 cifras: ');
  readln(N);
  writeln('Al quitarle las ultimas tres cifras queda el numero: ', Trunc(N/1000));
  readln();

end.

