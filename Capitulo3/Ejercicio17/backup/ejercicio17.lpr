program ejercicio17;

const
  PORC_DESCUENTO=0.10;

var
  nombreCliente, clienteMaxOferta: string[20];
  cantArticulos, cantOferta, maxCantOferta, cantClientesSoloOferta, i: byte;
  promocion: char;
  precioBase, montoTotal, totalDescuento, descuento: real;
  tieneArticuloNoOferta: boolean;


begin
  maxCantOferta := 0;
  cantClientesSoloOferta := 0;
  clienteMaxOferta := '';
  write('Ingrese nombre del cliente: ');
  readln(nombreCliente);
  while nombreCliente <> '***' do
  begin
    tieneArticuloNoOferta := false;
    montoTotal := 0;
    totalDescuento := 0;
    cantOferta := 0;
    repeat
      write('Cuantos articulos compro: ');
      readln(cantArticulos);
    until cantArticulos > 0;
    for i:=1 to cantArticulos do
      begin
        repeat
          write('Ingrese precio del articulo ', i, ': ');
          readln(precioBase);
        until precioBase > 0;
        montoTotal := montoTotal + precioBase;
        repeat
          write('Esta en promocion (S/N): ');
          readln(promocion);
          promocion := upcase(promocion);
        until (promocion='S') or (promocion='N');
        if promocion='S' then
           begin
                descuento := precioBase*PORC_DESCUENTO;
                totalDescuento := totalDescuento + descuento;
                cantOferta := cantOferta + 1;
           end
        else
              tieneArticuloNoOferta := true;
      end;
    writeln('Monto total: ', montoTotal:8:2);
    writeln('Total descuento: ', totalDescuento:8:2);
    writeln('Monto final: ', (montoTotal-totalDescuento):8:2);
    if not tieneArticuloNoOferta then
       cantClientesSoloOferta := cantClientesSoloOferta + 1;
    if cantOferta > maxCantOferta then
         begin
              maxCantOferta:= cantOferta;
              clienteMaxOferta:= nombreCliente;
         end;
    write('Ingrese nombre del cliente: ');
    readln(nombreCliente);
  end;
  writeln('El cliente que compro mas cantidad de articulos en oferta es: ', clienteMaxOferta);
  writeln('La cantidad de clientes que compraron solo articulos en oferta es: ', cantClientesSoloOferta);
  readln();
end.

