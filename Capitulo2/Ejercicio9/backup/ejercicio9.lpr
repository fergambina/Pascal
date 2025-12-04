program ejercicio9;

const
  SUELDO_BASICO=8000;
  PORC_COMISION=0.05;
  PORC_EXTRA=0.03;
  BONO_PRESENTISMO1=1000;
  DESCUENTO_FALTAS=0.93;
  PORC_PRESENTISMO2=0.02;
  DESCUENTO_FALTAS=0.93;

var
  sueldo,monto,x, bonus: real;
  presentismo: char;
  faltas: byte;

begin
  write('Ingrese monto de ventas minimo para extra (X): ');
  readln(x);
  write('Ingrese monto de ventas realizado: ');
  readln(monto);
  write('Tuvo presentismo: (S/N)');
  readln(presentismo);
  presentismo:=upcase(presentismo);
  write('Ingrese cantidad de dias que falto: ');
  readln(faltas);
  sueldo:=SUELDO_BASICO+(monto*PORC_COMISION);
  if monto>x then
     sueldo:=sueldo+(monto*PORC_EXTRA);
  if presentismo='S' then
     begin
       bonus:=monto*PORC_PRESENTISMO2;
       if BONO_PRESENTISMO1>bonus then
          bonus:=BONO_PRESENTISMO1;
       sueldo:=sueldo+bonus;
     end;
  if faltas>2 then
     sueldo:=sueldo*DESCUENTO_FALTAS;
  write('El vendedor cobro: $', sueldo:8:2);

  readln();

end.

