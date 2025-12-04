program ejercicio2;

function factorial(num: integer): integer;
var
  aux: integer;
begin
  if num = 0 then
     aux := 1
  else
    aux := num*factorial(num-1);
  factorial := aux;
end;

var
  num: integer;

begin
  repeat
    write('Ingrese un numero: ');
    readln(num);
  until num >= 0;
  writeln('El factorial de ', num, ' es ', factorial(num));
  readln();
end.

