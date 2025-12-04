program radar;

const
  MAXPATENTE = 30;
  MAXZONA = 10;
  MOTOS = 1000;
  AUTOS = 2000;
  CAMIONES = 5000;
type
  st3 = string[3];
  st7 = string[7];
  TVSt7 = array[1..MAXPATENTE] of st7;
  TVSt3 = array[1..MAXZONA] of st3;
  TVByte = array[1..MAXPATENTE] of byte;
  TVReal = array[1..MAXZONA] of real;


procedure leerFactores(var VZonas: TVSt3; var VFactores: TVReal; var N: byte);
var
  arch: text;
begin
  assign(arch, 'zonas.txt');
  reset(arch);
  N := 0;
  while not eof (arch) do
  begin
    N := N + 1;
    readln(arch, VZonas[N], VFactores[N]);
  end;
  close(arch);
end;

function esInfraccion(tipo, vel: byte): boolean;
begin
  case tipo of
  1: esInfraccion := vel > 100;
  2: esInfraccion := vel > 110;
  3: esInfraccion := vel > 90;
  else
    esInfraccion := false;
  end;
end;

function buscarZona(zona: st3; VZona: TVSt3; K: byte): byte;
var
  i: byte;
begin
  i := 1;
  while (i <= K) and (VZona[i] <> zona) do
        i := i + 1;
  if (i <= K) then
     buscarZona := i
  else
    buscarZona := 0;
end;

function calcularMulta(tipo, posZona: byte; VFactores: TVReal): real;
begin
  case tipo of
  1: calcularMulta := MOTOS * VFactores[posZona];
  2: calcularMulta := AUTOS * VFactores[posZona];
  3: calcularMulta := CAMIONES * VFactores[posZona];
  else
    calcularMulta := 0.0;
  end;
end;

procedure leerInfracciones(VZonas: TVSt3; VFactores: TVReal; N: byte; var VPatentes: TVSt7; var VZonasMultas: TVSt3; var VMultas: TVReal; var K: byte);
var
  arch: text;
  tipo, vel, posZona: byte;
  zona: st3;
  pat: st7;
  aux: char;
  multa: real;
begin
  assign(arch, 'radar.txt');
  reset(arch);
  K := 0;
  while not eof(arch) do
  begin
    read(arch, tipo, vel);
    if esInfraccion(tipo, vel) then
       begin
         readln(arch, aux, zona, pat);
         K := K + 1;
         posZona := buscarZona(zona, VZonas, N);
         multa := calcularMulta(tipo, posZona, VFactores);
         VPatentes[K] := pat;
         VZonasMultas[K] := zona;
         VMultas[K] := multa;
       end
    else
        readln(arch);
  end;
  close(arch);
end;

//PUNTO A

function noEsInfraccion(tipo, vel: byte): boolean;
begin
  case tipo of
  1: noEsInfraccion := vel <= 100;
  2: noesInfraccion := vel <= 110;
  3: noesInfraccion := vel <= 90;
  else
    noesInfraccion := false;
  end;
end;

function cantNoInfracciones(): byte;
var
  arch: text;
  cont, tipo, velocidad: byte;
begin
  assign(arch, 'radar.txt');
  reset(arch);
  cont := 0;
  while not eof (arch) do
  begin
    readln(arch, tipo, velocidad);
    if noEsInfraccion(tipo, velocidad) then
       cont := cont + 1;
  end;
  close(arch);
  cantNoInfracciones := cont;
end;

//PUNTO B

procedure patenteDeMultaMaxEnCadaZona(VPatentes: TVSt7; VMultas: TVReal; VZonas, VZonasMultas: TVSt3; N, K: byte);
var
  VPatentesMax: TVSt7;
  VMultasMax: TVReal;
  i, posZona: byte;
begin
  for i := 1 to N do
    VMultasMax[i] := 0;
  for i := 1 to K do
  begin
    posZona := buscarZona(VZonasMultas[i], VZonas, N);
    if VMultas[i] > VMultasMax[posZona] then
       begin
         VMultasMax[posZona] := VMultas[i];
         VPatentesMax[posZona] := VPatentes[i];
       end;
  end;
  for i := 1 to N do
      writeln('Para la zona ', VZonas[i], ' Patente = ', VPatentesMax[i]);
end;

function cantMultasPorZona(VZonasMultas: TVSt3; K: byte; zonaBuscada: st3): byte;
var
  i, cont: byte;
begin
  cont := 0;
  for i := 1 to K do
  begin
    if VZonasMultas[i] = zonaBuscada then
       cont := cont + 1;
  end;
  cantMultasPorZona := cont;
end;

var
  VPatentes: TVSt7;
  VZonas: TVSt3;
  VFactores: TVReal;
  N, K, posZona: byte;
  VZonasMultas: TVSt3;
  VMultas: TVReal;
  zonaBuscada: st3;

begin
  leerFactores(VZonas, VFactores, N);
  leerInfracciones(VZonas, VFactores, N, VPatentes, VZonasMultas, VMultas, K);
  writeln('Cantidad  de lecturas de radar que no corresponden a infracciones: ', cantNoInfracciones);
  writeln();
  patenteDeMultaMaxEnCadaZona(VPatentes, VMultas, VZonas, VZonasMultas, N, K);
  writeln();
  write('Ingrese una zona: ');
  readln(zonaBuscada);
  posZona := buscarZona(zonaBuscada, VZonas, K);
  if posZona <> 0 then
     writeln('Para la zona: ', zonaBuscada, ' Cantidad de multas: ', cantMultasPorZona(VZonasMultas, K, zonaBuscada))
  else
    writeln('No existe la zona');
  readln();

end.

