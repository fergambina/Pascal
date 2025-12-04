program ejercicio4;

var
  cantNum, pos, i: byte;
  numActual, numSiguiente, dif, difMax: integer;


begin
  difMax:=-9999;
  pos:=0;
  write('Ingrese cantidad de numeros: ');
  readln(cantNum);
  if cantNum<2 then
    writeln('Debe ingresar al menos dos numeros para continuar.')
  else
    begin
      write('Ingrese el primer numero: ');
      readln(numActual);
      for i:=2 to cantNum do
      begin
        write('Ingrese el siguiente numero: ');
        readln(numSiguiente);
        dif:=numActual-numSiguiente;
        if dif>difMax then
          begin
            difMax:=dif;
            pos:=i-1;
          end;
        numActual:=numSiguiente;
      end;
      writeln('La maxima diferencia es ', difMax, ' y corresponde al par ', pos);
    end;
  readln();
end.

