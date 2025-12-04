program ejercicio1;

var
  car: char;

begin
  write('Ingrese un caracter: ');
  readln(car);
  if (car>='A') and (car<='Z') then
     write('El caracter ingresado es letra mayuscula.')
  else
      if (car>='a') and (car<='z') then
         write('El caracter ingresado es letra minuscula.')
      else
        write('El caracter ingresado es otro cualquiera.');
  readln();

end.

