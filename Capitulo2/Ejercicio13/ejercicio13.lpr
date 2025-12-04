program ejercicio13;

const
  VAL_DOLAR=120.80;
  VAL_EURO=150.10;
  VAL_REAL=26.50;

var
  cantPesos, cantMonedaExtranjera: real;
  tipoMoneda: char;

begin
  write('Ingrese cantidad de pesos: ');
  readln(cantPesos);
  if cantPesos>0 then
     begin
       write('Ingrese tipo de moneda (D,E,R): ');
       readln(tipoMoneda);
       tipoMoneda:=upcase(tipoMoneda);
       case tipoMoneda of
       'D':
         begin
           cantMonedaExtranjera:=cantPesos/VAL_DOLAR;
           writeln('Puede comprar ', cantMonedaExtranjera:8:2, ' dolares');
         end;
       'E':
         begin
           cantMonedaExtranjera:=cantPesos/VAL_EURO;
           writeln('Puede comprar ', cantMonedaExtranjera:8:2, ' euros');
         end;
       'R':
         begin
           cantMonedaExtranjera:=cantPesos/VAL_REAL;
           writeln('Puede comprar ', cantMonedaExtranjera:8:2, ' reales');
         end;
       else
         writeln('Tipo de moneda ingresado no valido. No puede comprar.');
       end;
     end
  else
      writeln('Cantidad de pesos ingresados no valido. No puede comprar.');

  readln();
end.

