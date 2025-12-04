program ejercicio6;

type
  st20 = string[20];
  TRAcumMensualEmpleado = record
    legajo, nroFactMayorVenta: word;
    nombre: st20;
    importeMayorVenta, totalVentas: real;
  end;
  TRVentaEfectuada = record
    legajo, nroFactura: word;
    importe: real;
  end;
  TArAcumMensualEmpleados = file of TRAcumMensualEmpleado;
  TArVentasEfectuadas = file of TRVentaEfectuada;

  procedure cargaAcumMensual(var acumMensual: TArAcumMensualEmpleados);
  var
    arch: text;
    RA: TRAcumMensualEmpleado;
    aux: char;
  begin
    assign(arch, 'acum.txt');
    reset(arch);
    rewrite(acumMensual);
    while not eof (arch) do
    begin
      readln(arch, RA.legajo, aux, RA.nombre, RA.totalVentas, RA.nroFactMayorVenta, RA.importeMayorVenta);
      write(acumMensual, RA);
    end;
    close(arch);
    close(acumMensual);
  end;

  procedure listaAcumMensual(var acumMensual: TArAcumMensualEmpleados);
  var
    RA: TRAcumMensualEmpleado;
  begin
    reset(acumMensual);
    read(acumMensual, RA);
    writeln('---------------------------------------------------------------------------------------------------------------');
    writeln('                                            LISTADO DE EMPLEADOS                                               ');
    writeln('---------------------------------------------------------------------------------------------------------------');
    writeln('Legajo | Nombre y Apellido | Total ventas | Nro Factura de mayor venta del mes | Importe de mayor venta del mes');
    writeln('---------------------------------------------------------------------------------------------------------------');
    while not eof (acumMensual) do
    begin
      writeln(RA.legajo:5, RA.nombre:25, RA.totalVentas:10:2, RA.nroFactMayorVenta:25, RA.importeMayorVenta:35:2);
      read(acumMensual, RA);
    end;
    close(acumMensual);
  end;

  procedure cargaVentasEfectuadas(var ventasEfectuadas: TArVentasEfectuadas);
  var
    arch: text;
    RV: TRVentaEfectuada;
  begin
    assign(arch, 'ventasEfectuadas.txt');
    reset(arch);
    rewrite(ventasEfectuadas);
    while not eof (arch) do
    begin
      readln(arch, RV.legajo, RV.nroFactura, RV.importe);
      write(ventasEfectuadas, RV);
    end;
    close(arch);
    close(ventasEfectuadas);
  end;

  procedure listaVentasEfectuadas(var ventasEfectuadas: TArVentasEfectuadas);
  var
    RV: TRVentaEfectuada;
  begin
    reset(ventasEfectuadas);
    read(ventasEfectuadas, RV);
    writeln('---------------------------------');
    writeln('   LISTADO DE VENTAS EFECTUADAS  ');
    writeln('---------------------------------');
    writeln('Legajo | Nro de factura | Importe');
    writeln('---------------------------------');
    while not eof (ventasEfectuadas) do
    begin
      writeln(RV.legajo, RV.nroFactura:11, RV.importe:17:2);
      read(ventasEfectuadas, RV);
    end;
    close(ventasEfectuadas);
  end;

  procedure enfrentamiento(var acumMensual: TArAcumMensualEmpleados; var ventasEfectuadas: TArVentasEfectuadas; nombre: st20);
  var
    RA: TRAcumMensualEmpleado;
    RV: TRVentaEfectuada;
    temp: TArAcumMensualEmpleados;
    totalImporte: real;
  begin
    reset(acumMensual);
    reset(ventasEfectuadas);
    assign(temp, 'temp.dat');
    rewrite(temp);
    read(acumMensual, RA);
    read(ventasEfectuadas, RV);
    while not eof (acumMensual) or not eof (ventasEfectuadas) do
      if RA.legajo = RV.legajo then
      begin
        while RA.legajo = RV.legajo do
        begin
          if RV.importe > RA.importeMayorVenta then
          begin
            RA.importeMayorVenta := RV.importe;
            RA.nroFactMayorVenta := RV.nroFactura;
          end;
          RA.totalVentas := RA.totalVentas + RV.importe;
          read(ventasEfectuadas, RV);
        end;
        write(temp, RA);
        writeln('Comision del empleado ', RA.legajo, ': $', (RA.totalVentas*0.05):5:2);
        read(acumMensual, RA);
      end
      else
          if RA.legajo < RV.legajo then
          begin
            write(temp, RA);
            read(acumMensual, RA);
          end
          else
              read(ventasEfectuadas, RV);
      close(acumMensual);
      close(ventasEfectuadas);
      close(temp);
      erase(acumMensual);
      rename(temp, nombre);
      listaAcumMensual(acumMensual);

  end;



var
  acumMensual: TArAcumMensualEmpleados;
  ventasEfectuadas: TArVentasEfectuadas;

begin
  assign(acumMensual, 'acumMensual.dat');
  assign(ventasEfectuadas, 'ventasEfectuadas.dat');
  cargaAcumMensual(acumMensual);
  listaAcumMensual(acumMensual);
  writeln;
  cargaVentasEfectuadas(ventasEfectuadas);
  listaVentasEfectuadas(ventasEfectuadas);
  writeln;
  enfrentamiento(acumMensual, ventasEfectuadas, 'acumMensual.dat');
  readln;
end.

