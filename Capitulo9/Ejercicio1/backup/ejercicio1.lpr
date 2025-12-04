program ejercicio1;

const
  maxDestino = 30;

type
  st15 = string[15];
  TRegPaquete = record
    codPaquete: word;
    peso, montoAsegurado: real;
    codDestino: byte;
  end;
  TArchPaquetes = file of TRegPaquete;

  TRegDestino = record
    codDestino: byte;
    descripcion: st15;
  end;
  TArchDestinos = file of TRegDestino;

  TVSt15 = array[1..maxDestino] of st15;

  TVByte = array[1..maxDestino] of byte;

procedure cargarArchPaquetes(var archPaquetes: TArchPaquetes);
var
  arch: text;
  paquete: TRegPaquete;
begin
  assign(arch, 'paquetes.TXT');
  reset(arch);
  rewrite(archPaquetes);
  while not eof(arch) do
  begin
    with paquete do
      readln(arch, codPaquete, peso, codDestino, montoAsegurado);
    write(archPaquetes, paquete);
  end;
  close(arch);
  close(archPaquetes);
end;

procedure cargarArchDestinos(var archDestinos: TArchDestinos);
var
  arch: text;
  destino: TRegDestino;
  aux: char;
begin
  assign(arch, 'destinos.TXT');
  reset(arch);
  rewrite(archDestinos);
  while not eof(arch) do
  begin
    with destino do
      readln(arch, codDestino, aux, descripcion);
    write(archDestinos, destino);
  end;
  close(arch);
  close(archDestinos);
end;

procedure listarArchPaquetes(var archPaquetes: TArchPaquetes);
var
  paquete: TRegPaquete;
  cant: integer;
begin
  reset(archPaquetes);
  cant := filesize(archPaquetes);
  writeln('LISTADO DE PAQUETES');
  writeln('---------------------');
  while not eof(archPaquetes) do
  begin
    read(archPaquetes, paquete);
    writeln('Codigo de paquete   : ', paquete.codPaquete);
    writeln('Peso                : ', paquete.peso:0:2);
    writeln('Codigo de destino   : ', paquete.codDestino);
    writeln('Monto asegurado     : $', paquete.montoAsegurado:0:2);
    writeln;
  end;
  writeln('Cantidad de paquetes: ', cant);
  close(archPaquetes);
end;

procedure listarArchDestinos(var archDestinos: TArchDestinos);
var
  destino: TRegDestino;
  cant: integer;
begin
  reset(archDestinos);
  cant := filesize(archDestinos);
  writeln('LISTADO DE DESTINOS');
  writeln('---------------------');
  while not eof(archDestinos) do
  begin
    read(archDestinos, destino);
    writeln('Codigo de destino : ', destino.codDestino);
    writeln('Descripcion        : ', destino.descripcion);
    writeln;
  end;
  writeln('Cantidad de destinos: ', cant);
  close(archDestinos);
end;

//Punto A

function pesoPromedio(var archPaquetes: TArchPaquetes): real;
var
  acumPeso: real;
  paquete: TRegPaquete;
begin
  reset(archPaquetes);
  acumPeso := 0;
  while not eof (archPaquetes) do
  begin
    read(archPaquetes, paquete);
    acumPeso := acumPeso + paquete.peso;
  end;
  pesoPromedio := acumPeso / filesize(archPaquetes);  //Supongo que hay paquetes cargados.
  close(archPaquetes);
end;

//Punto B

function obtenerTotalMontoAsegurado(var archPaquetes: TArchPaquetes): real;
var
  totalMontoAsegurado: real;
  paquete: TRegPaquete;
begin
  reset(archPaquetes);
  totalMontoAsegurado := 0;
  while not eof (archPaquetes) do
  begin
    read(archPaquetes, paquete);
    totalMontoAsegurado := totalMontoAsegurado + paquete.montoAsegurado;
  end;
  close(archPaquetes);
  obtenerTotalMontoAsegurado := totalMontoAsegurado;
end;

//Punto C

procedure cargarVecDestinos(var archDestinos: TArchDestinos; var VDestinos: TVSt15);
var
  destino: TRegDestino;
begin
  reset(archDestinos);
  while not eof (archDestinos) do
  begin
    read(archDestinos, destino);
    VDestinos[destino.codDestino] := destino.descripcion;
  end;
  close(archDestinos);
end;

procedure inicializarTVByte(var vec: TVByte);
var
  i: byte;
begin
  for i := 1 to maxDestino do
      vec[i] := 0;
end;

procedure cargarVecContador(var archPaquetes: TArchPaquetes; var VContador: TVByte);
var
  paquete: TRegPaquete;
begin
  reset(archPaquetes);
  inicializarTVByte(VContador);
  while not eof (archPaquetes) do
  begin
    read(archPaquetes, paquete);
    VContador[paquete.codDestino] := VContador[paquete.codDestino] + 1;
  end;
  close(archPaquetes);
end;

procedure obtenerListado(VDestinos: TVSt15; VContador: TVByte);
var
  total, i: byte;
begin
  writeln;
  writeln('DESTINO         CANTIDAD DE PAQUETES');
  total := 0;
  for i := 1 to maxDestino do
      begin
        if VDestinos[i] <> '0' then
        begin
          writeln(VDestinos[i]:15, VContador[i]:22);
          total := total + VContador[i];
        end;
      end;
  writeln('TOTAL: ', total);
end;

var
  archPaquetes: TArchPaquetes;
  archDestinos: TArchDestinos;
  VDestinos: TVSt15;
  VContador: TVByte;

begin
  assign(archPaquetes, 'paquetes.dat');
  assign(archDestinos, 'destinos.dat');
  cargarArchPaquetes(archPaquetes);
  cargarArchDestinos(archDestinos);
  listarArchPaquetes(archPaquetes);
  listarArchDestinos(archDestinos);
  writeln('Peso promedio de los paquetes: ', pesoPromedio(archPaquetes));
  writeln('Monto total asegurado: ', obtenerTotalMontoAsegurado(archPaquetes));
  cargarVecDestinos(archDestinos, VDestinos);
  cargarVecContador(archPaquetes, VContador);
  obtenerListado(VDestinos, VContador);
  readln;
end.

