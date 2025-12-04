program ejercicio3;

function sumaPrimerosNaturales(num: word): word;
var
  aux: word;
  i: byte;
begin
  aux := 0;
  for i:=1 to num do
      aux := aux + i;
  sumaPrimerosNaturales := aux;
end;

var
  num: byte;

begin
  repeat
    write('Ingrese un numero natural: ');
    readln(num);
  until num > 0;
  writeln('La suma de los ', num, ' primeros numeros naturales es :' , sumaPrimerosNaturales(num));
  readln();
end.

