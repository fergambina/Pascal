program ejercicio2;

const
  maxTarjetas = 100;

type
  st10 = string[10];
  TRegTarjeta = record
    numero: word;
    nombre: st10;
    tope, gastoMes: real;
  end;
  TArchTarjetas = file of TRegTarjeta;
  TVWord = array[0..maxTarjetas] of word;
  TRegRechazado = record
    numero: word;
    codOperacion: byte;
    monto: real;
  end;
  TArchRechazados = file of TRegRechazado;

  procedure cargaDatosTarjetas(var archTarjetas: TArchTarjetas);
  var
    arch: text;
    tarjeta: TRegTarjeta;
    aux: char;
  begin
    assign(arch, 'tarjetas.txt');
    reset(arch);
    rewrite(archTarjetas);
    while not eof (arch) do
    begin
      readln(arch, tarjeta.numero, aux, tarjeta.nombre, tarjeta.tope, tarjeta.gastoMes);
      write(archTarjetas, tarjeta);
    end;
    close(arch);
    close(archTarjetas);
  end;

  procedure listaDatosTarjetas(var archTarjetas: TArchTarjetas);
  var
    tarjeta: TRegTarjeta;
  begin
    reset(archTarjetas);
    writeln('---LISTADO DE TARJETAS---');
    while not eof (archTarjetas) do
    begin
      read(archTarjetas, tarjeta);
      with tarjeta do
      begin
        writeln('Numero de tarjeta: ', numero);
        writeln('Nombre: ', nombre);
        writeln('Tope: $', tope:5:2);
        writeln('Gasto del mes (hasta el momento): $', gastoMes:5:2);
        writeln;
      end;
    end;
    close(archTarjetas);
  end;

  procedure generarTablaTarjetas(var archTarjetas: TArchTarjetas; var VTarjetas: TVWord);
  var
    tarjeta: TRegTarjeta;
    i: byte;
  begin
    reset(archTarjetas);
    i := 0;
    while not eof (archTarjetas) do
    begin
      read(archTarjetas, tarjeta);
      VTarjetas[i] := tarjeta.numero;
      i := i + 1;
    end;
    close(archTarjetas);
  end;

  function buscarTarjeta(VTarjetas: TVWord; numero: word): byte;
  var
    i: byte;
  begin
    i := 0;
    while VTarjetas[i] <> numero do
          i := i + 1;
    buscarTarjeta := i;
  end;

  procedure procesarCompras(var archTarjetas: TArchTarjetas; var archRechazados: TArchRechazados; VTarjetas: TVWord);
  var
    tarjeta: TRegTarjeta;
    rechazado: TRegRechazado;
    numero: word;
    codOperacion, posTarjeta: byte;
    monto: real;
  begin
    rewrite(archRechazados);
    reset(archTarjetas);
    write('Ingrese numero de tarjeta (999 para finalizar): ');
    readln(numero);
    while numero <> 999 do
    begin
         write('Ingrese codigo de operacion: ');
         readln(codOperacion);
         write('Ingrese monto: ');
         readln(monto);
         posTarjeta := buscarTarjeta(VTarjetas, numero);
         seek(archTarjetas, posTarjeta);
         read(archTarjetas, tarjeta);
         if tarjeta.gastoMes + monto <= tarjeta.tope then
         begin
           tarjeta.gastoMes := tarjeta.gastoMes + monto;
           seek(archTarjetas, posTarjeta);
           write(archTarjetas, tarjeta);
         end
         else
         begin
              rechazado.numero := numero;
              rechazado.codOperacion := codOperacion;
              rechazado.monto := monto;
              write(archRechazados, rechazado);
         end;
         write('Ingrese numero de tarjeta (999 para finalizar): ');
         readln(numero);
    end;
    close(archTarjetas);
    close(archRechazados);
  end;

  procedure listaRechazados(var archRechazados: TArchRechazados);
  var
    rechazado: TRegRechazado;
  begin
    reset(archRechazados);
    writeln('--- Listado de operaciones rechazadas rechazados --- ');
    while not eof (archRechazados) do
    begin
      read(archRechazados, rechazado);
      writeln('Numero de tarjeta: ', rechazado.numero);
      writeln('Codigo de operacion: ', rechazado.codOperacion);
      writeln('Monto: $', rechazado.monto:5:2);
    end;
    close(archRechazados);
  end;

var
  archTarjetas: TArchTarjetas;
  VTarjetas: TVWord;
  archRechazados: TArchRechazados;

begin
  assign(archTarjetas, 'tarjetas.dat');
  assign(archRechazados, 'rechazados.dat');
  cargaDatosTarjetas(archTarjetas);
  listaDatosTarjetas(archTarjetas);
  generarTablaTarjetas(archTarjetas, VTarjetas);
  procesarCompras(archTarjetas, archRechazados, VTarjetas);
  writeln('--- LISTADOS ACTUALIZADOS ---');
  listaDatosTarjetas(archTarjetas);
  listaRechazados(archRechazados);
  readln;
end.

