program ejercicio13;


const
  maxElem = 100;
  INCREMENTO = 10;
  IMPORTE_MOTO = 150;
  IMPORTE_AUTO_CAMIONETA = 300;
  IMPORTE_CAMION = 470;
  IMPORTE_COLECTIVO = 390;

type
  TVByte = array[1..maxElem] of byte;
  TVReal = array[1..maxElem] of real;

procedure inicializarTVByte(var VByte: TVByte; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
      VByte[i] := 0;
end;

procedure inicializarTVReal(var VReal: TVReal; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
      VReal[i] := 0;
end;

procedure generarDatosCabinas(var contVehiculos: TVByte; var importes: TVReal; N: byte);
var
  cabina, tipoVehiculo, hora: byte;
  arch: text;
  importe: real;
begin
  inicializarTVByte(contVehiculos,N);
  inicializarTVReal(importes,N);
  assign(arch, 'datos.txt');
  reset(arch);
  while not eof(arch) do
  begin
    readln(arch, cabina, tipoVehiculo, hora);
    contVehiculos[cabina] := contVehiculos[cabina] + 1;
    case tipoVehiculo of
    1:
      if (hora >= 10) and (hora <= 18) then
         importe := IMPORTE_MOTO + (IMPORTE_MOTO*INCREMENTO)/100
      else
        importe := IMPORTE_MOTO;
    2,3:
      if (hora >= 10) and (hora <= 18) then
         importe := IMPORTE_AUTO_CAMIONETA + (IMPORTE_AUTO_CAMIONETA*INCREMENTO)/100
      else
        importe := IMPORTE_AUTO_CAMIONETA;
    4:
      if (hora >= 10) and (hora <= 18) then
         importe := IMPORTE_CAMION + (IMPORTE_CAMION*INCREMENTO)/100
      else
        importe := IMPORTE_CAMION;
    5:
      if (hora >= 10) and (hora <= 18) then
         importe := IMPORTE_COLECTIVO + (IMPORTE_COLECTIVO*INCREMENTO)/100
      else
        importe := IMPORTE_COLECTIVO;
    end; //Fin del case
    importes[cabina] := importes[cabina] + importe;
  end; // Fin del ciclo while
  close(arch);
end;

function cabinaRecaudacionMax(importes: TVReal; N: byte): byte;
var
  i, posImporteMax: byte;
  importeMax: real;
begin
  importeMax := 0;
  for i := 1 to N do
      if importes[i] > importeMax then
         begin
           posImporteMax := i;
           importeMax := importes[i];
         end;
  cabinaRecaudacionMax := posImporteMax;
end;

procedure escribirContVehiculosPorCabina(contVehiculos: TVByte; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
      writeln('Cabina', i, ' : ', contVehiculos[i], ' vehiculos');
  writeln();
end;

procedure escribirImportesDeCabinas(importes: TVReal; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
      writeln('Cabina', i, ' : ', importes[i]:5:2);
  writeln();
end;

var
  contVehiculos: TVByte;
  importes: TVReal;
  N: byte;

begin
  repeat
    write('Ingrese cantidad de cabinas: (N<=100) ');
    readln(N);
  until (N > 0) and (N <= 100);
  generarDatosCabinas(contVehiculos,importes,N);
  writeln();
  escribirContVehiculosPorCabina(contVehiculos,N);
  escribirImportesDeCabinas(importes,N);
  writeln();
  writeln('La cabina que mas recaudo fue la cabina ', cabinaRecaudacionMax(importes,N));
  readln();

end.

