program ejercicio6;

var
  saldoInicial,saldoActual, monto: real;
  tipoMov: char;
  cantNoPudoRetirar: byte;

begin
  cantNoPudoRetirar := 0;
  saldoActual:=0;
  write('Ingrese saldo inicial: ');
  readln(saldoInicial);
  saldoActual:=saldoInicial;
  repeat
    write('Ingrese operacion a realizar (D=deposito, R=retiro, F=finalizar): ');
    readln(tipoMov);
    tipoMov := upcase(tipoMov);
  until (tipoMov='D') or (tipoMov='R') or (tipoMov='F');
  while tipoMov<>'F' do
  begin
    write('Ingrese monto: ');
    readln(monto);
    if tipoMov='D' then
       saldoActual := saldoActual + monto
    else
      begin
           if saldoActual<monto then
              cantNoPudoRetirar := cantNoPudoRetirar + 1
           else
               saldoActual := saldoActual - monto;
      end;
    repeat
    write('Ingrese operacion a realizar (D=deposito, R=retiro, F=finalizar): ');
    readln(tipoMov);
    tipoMov := upcase(tipoMov);
    until (tipoMov='D') or (tipoMov='R') or (tipoMov='F');
  end;
  writeln('El saldo exacto despues de procesar las transacciones es de $', saldoActual:8:2);
  writeln('La cantidad de veces que no pudo retirar dinero por insuficiencia de fondos es ', cantNoPudoRetirar);
  readln();
end.

