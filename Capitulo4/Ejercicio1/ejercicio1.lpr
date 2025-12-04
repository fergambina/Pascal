program ejercicio1;

var
  car: char;

function esLetra(car: char): boolean;
begin
  car := upcase(car);
  esLetra := (car >= 'A') and (car <= 'Z');
end;

begin
  write('Ingrese un caracter: ');
  readln(car);
  if esLetra(car) then
     writeln(car, ' es una letra.')
  else
    writeln(car, ' no es una letra.');
  readln();
end.

