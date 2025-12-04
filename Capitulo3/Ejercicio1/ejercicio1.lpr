program ejercicio1;

var
  num, max: integer;
  cantNum, i, pos, ocurrencias: byte;
  hayImpares: boolean;

begin
  write('Ingrese cantidad de numeros: ');
  readln(cantNum);
  ocurrencias:=0;
  max:=-9999;
  hayImpares:=false;
  for i:=1 to cantNum do
  begin
    write('Ingrese un numero: ');
    readln(num);
    if num>max then
       begin
         max:=num;
         ocurrencias:=1;
         pos:=i;
       end
    else
        if num=max then
           ocurrencias:=ocurrencias+1;
    if odd(num) then
       begin
         hayImpares:=true;
         if num<minImpares then
            minImpares:=num
       end;
  end;
  writeln(max,' - ', pos, ' º lugar ', ocurrencias, ' ocurrencias');
  if hayImapres then
     writeln('El minimo de los imapres es ', minImpares)
  else
      writeln('No hay numeros imapres ingresados');
  readln();
end.

