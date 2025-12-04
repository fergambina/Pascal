program ejercicio21;

var
  anterior, numero, maxActual, contadorActual, contSubconjuntos, maxCantidad, subMasNumeroso: word;

begin
  contSubconjuntos := 0;
  contadorActual := 0;
  maxActual := 0;
  maxCantidad := 0;
  write('Ingrese un numero: ');
  readln(numero);
  anterior := numero;
  while not ((anterior = 0) and (numero = 0)) do
  begin
      if numero = 0 then
      begin
           if contadorActual > 0 then
           begin
              contSubconjuntos := contSubconjuntos + 1;
              writeln('Subconjunto ', contSubconjuntos, ' Maximo: ', maxActual);
              if contadorActual > maxCantidad then
              begin
                      maxCantidad := contadorActual;
                      subMasNumeroso := contSubconjuntos;
              end;
           end;
           contadorActual := 0;
           maxActual := 0;
      end
      else
      begin
          contadorActual := contadorActual + 1;
          if (contadorActual = 1) or (numero > maxActual) then
             maxActual := numero;
      end;
      anterior := numero;
      write('Ingrese un numero: ');
      readln(numero);
  end; //Fin del while
  if contSubconjuntos > 0 then
     writeln('El subconjunto con mas elementos es: ', subMasNumeroso)
  else
    writeln('No se registraron subconjuntos');
  readln();
end.

