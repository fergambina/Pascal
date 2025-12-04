{
En un archivo de texto se registraron las compras de N titulares de tarjetas de crédito de la siguiente
forma:
- Código de Cliente y a continuación sus compras: no se sabe cuántas son, por cada una:
• Tipo de compra: (C=combustible, S=supermercado, O=otros, F=fin de datos)
• Día (1..31)
• Monto
El banco ofrece un descuento de:
- 5% los días 10, 20 y 30 para el tipo Otros si el monto supera los $300.
- 10% para Combustible en la 2o quincena.
- 15% para Supermercado en la 1o quincena.
Se pide:
a) Código del cliente y total abonado, por cada cliente que no se benefició con ningún descuento.
b) Cuántos clientes obtuvieron descuento en los tres rubros.
c) Informar cuánto ahorró cada cliente.
En la solución debe desarrollar la función Descuento, que a partir del tipo de compra, día y monto
devuelva el correspondiente descuento.
}


program ejercicio8;

function descuento(tipoCompra: char; dia: byte; monto: real): real;
const
  DESCUENTO_OTROS = 5;
  DESCUENTO_COMBUSTIBLE = 10;
  DESCUENTO_SUPERMERCADO = 15;
begin
  case tipoCompra of
        'O':
            if ((dia = 10) or (dia = 20) or (dia = 30)) and ((monto > 300)) then
               descuento := (monto*DESCUENTO_OTROS)/100
            else
                descuento := 0;
        'C':
            if (dia >= 15) then
               descuento := (monto*DESCUENTO_COMBUSTIBLE)/100
            else
                descuento:= 0;
        'S':
            if (dia <= 14) then
               descuento := (monto*DESCUENTO_SUPERMERCADO)/100
            else
                descuento := 0;
        else
            descuento := 0;
  end;
end;

var
  arch: text;
  dia, descuentoTresRubros: byte;
  codigoCliente: word;
  tipoCompra: char;
  monto, montoTotal, descuentoTotal: real;
  primerTipo, segundoTipo, tercerTipo: boolean;

begin
  descuentoTresRubros := 0;
  assign(arch,'datos.TXT');
  reset(arch);
  while not eof (arch) do
  begin
    montoTotal := 0;
    descuentoTotal := 0;
    primerTipo := false;
    segundoTipo := false;
    tercerTipo := false;
    readln(arch, codigoCliente);
    read(arch, tipoCompra);
    while tipoCompra <> 'F' do //Calculo el descuento total y el monto total para cada cliente.
    begin
      readln(arch, dia, monto);
      if not ((primerTipo) and (segundoTipo) and (tercerTipo)) then  //Si ya verifico que tiene descuento en los tres rubros no ingresa al if.
        case tipoCompra of
        'O':
           if ((dia = 10) or (dia = 20) or (dia = 30)) and ((monto > 300)) then
              primerTipo := true;
        'C':
            if (dia >= 15) then
               segundoTipo := true;
        'S':
            if (dia <= 14) then
               tercerTipo := true;
        end; //Fin del case
      descuentoTotal := descuentoTotal + descuento(tipoCompra, dia, monto);
      montoTotal := montoTotal + monto;
      read(arch, tipoCompra);
    end; //Fin del while interno.
    if descuentoTotal = 0 then  //a)
    begin
      writeln('Codigo del cliente que no se beneficio con ningun descuento: ', codigoCliente);
      writeln('Total abonado: $', montoTotal:8:2);
    end
    else    //c)
    begin
       writeln('Codigo del cliente: ', codigoCliente);
       writeln('El cliente ahorro: ', descuentoTotal:8:2);
    end;
    if (primerTipo) and (segundoTipo) and (tercerTipo) then
       descuentoTresRubros := descuentoTresRubros + 1;
    readln(arch);  //Hace el salto de linea cuando termina de procesar un cliente.
  end; //Fin del while externo.
  close(arch);
  if descuentoTresRubros > 0 then
     writeln(descuentoTresRubros, ' clientes obtuvieron descuento en los tres rubros')
  else
      writeln('No se registraron clientes con descuento en los tres rubros');
  readln();
end.

