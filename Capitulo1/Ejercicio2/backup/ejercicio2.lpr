program ejercicio2;

const
  PRIMER_TERMINO=1;
  RAZON = 3;

type
  TNumero = integer;

var
  terminoK, posicionK: TNumero;


begin
  //Caso A
  write('Ingrese la posicion K: ');
  readln(posicionK);
  terminoK := PRIMER_TERMINO + RAZON*(posicionK - 1);
  writeln('El termino en la posicion ', posicionK, ' es: ', terminoK);
  writeln('La diferencia entre el termino K y K+1 es: ', RAZON);
  readln();
end.

