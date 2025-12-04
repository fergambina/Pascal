program ejercicio3;

var
  cantNum, i, cont: byte;
  actual, siguiente: integer;


begin
  cont:=0;
  write('Ingrese cantidad de numeros: ');
  readln(cantNum);
  if cantNum>0 then
      begin
      write('Ingrese un numero: ');
      readln(actual);
      for i:=2 to cantNum do
        begin
          write('Ingrese un numero: ');
          readln(siguiente);
          if siguiente>actual then
             cont:=cont+1;
          actual:=siguiente;
        end;
      writeln('El número superó al anterior ', cont, ' veces.');
      end
  else
      writeln('Debe ingresar al menos un numero.');
  readln();
end.

