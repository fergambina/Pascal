program ejercicio6;

var
  saldoInicial,saldoActual, monto: real;
  tipoMov: char;
  cantNoPudoRetirar: byte;
  arch: text;

begin
  cantNoPudoRetirar := 0;
  saldoActual := 0;
  assign(arch,'movimientos.txt');
  reset(arch);
  readln(arch,saldoInicial);
  saldoActual := saldoInicial;
  while not eof(arch) do                      //SUPONGO QUE LOS DATOS en el archivo YA ESTAN VALIDADOS.
  begin
    readln(arch,tipoMov);
    readln(arch,monto);
    if tipoMov='D' then
       saldoActual := saldoActual + monto
    else
      begin
           if saldoActual<monto then
              cantNoPudoRetirar := cantNoPudoRetirar + 1
           else
               saldoActual := saldoActual - monto;
      end;
  end;
  close(arch);
  writeln('El saldo exacto despues de procesar las transacciones es de $', saldoActual:8:2);
  writeln('La cantidad de veces que no pudo retirar dinero por insuficiencia de fondos es ', cantNoPudoRetirar);
  readln();
end.

