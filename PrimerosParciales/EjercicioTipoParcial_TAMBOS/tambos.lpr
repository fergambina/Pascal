program tambos;

const
  maxElem = 20;

type
  st4 = string[4];
  TVSt4 = array[1..maxElem] of st4;
  TVWord = array[1..maxElem] of word;
  TVReal = array[1..maxElem] of real;

procedure cargarDatosTambos(var VCod: TVSt4; var VTot: TVWord; var VProm: TVReal; var N: byte);
var
  arch: text;
  litrosDiarios: word;
  cantDias: byte;
begin
  assign(arch, 'tambos.txt');
  reset(arch);
  N := 0;
  while not eof(arch) do
  begin
    N := N + 1;
    cantDias := 0;
    VTot[N] := 0;
    readln(arch, VCod[N]);
    read(arch, litrosDiarios);
    while litrosDiarios <> 0 do
    begin
         VTot[N] := VTot[N] + litrosDiarios;
         cantDias := cantDias + 1;
         read(arch, litrosDiarios);
    end;
    readln(arch);
    if cantDias <> 0 then
       VProm[N] := VTot[N] / cantDias;
    else
        VProm[N] := 0;
  end;
  close(arch);
end;

procedure mostrarDatosTambos(VCod: TVSt4; VTot: TVWord; VProm: TVReal; N: byte);
var
  i: byte;
begin
  writeln('Codigo   Total   Promedio');
  for i := 1 to N do
    writeln(VCod[i]:6, VTot[i]:8, VProm[i]:10:2);
end;

function codMasLecheEntrego(VCod: TVSt4; VTot: TVWord; N: byte): st4;
var
  i, posMasLeche: byte;
begin
  posMasLeche := 1;
  for i := 2 to N do
  begin
    if VTot[i] > VTot[posMasLeche] then
       posMasLeche := i;
  end;
  codMasLecheEntrego := VCod[posMasLeche];
end;

function superanUnPromedioDeLitrosDeEntrega(VProm: TVReal; N: byte; X: real): byte;
var
  i, cont: byte;
begin
     cont := 0;
     for i := 1 to N do
     begin
       if VProm[i] > X then
          cont := cont + 1;
     end;
     superanUnPromedioDeLitrosDeEntrega := cont;
end;

function buscaTambo(VCod: TVSt4; N: byte; codTambo: st4): byte;
var
  i: byte;
begin
  i := 1;
  while (i <= N) and (VCod[i] <> codTambo) do
        i := i + 1;
  if (i <= N) then
     buscaTambo := i
  else
    buscaTambo := 0;
end;

var
  VCod: TVSt4;
  VTot: TVWord;
  VProm: TVReal;
  N, posCodTambo: byte;
  X: real;
  codTambo: st4;

begin
  cargarDatosTambos(VCod, VTot, VProm, N);
  mostrarDatosTambos(VCod, VTot, VProm, N);
  writeln();
  writeln('Entrego mas leche: ', codMasLecheEntrego(VCod, VTot, N));
  writeln();
  repeat
    write('Ingrese litros de entrega: ');
    readln(X);
  until (X >0);
  writeln('Cantidad de tambos que superaron un promedio de ', X:5:2, ' litros de entrega: ', superanUnPromedioDeLitrosDeEntrega(VProm, N, X));
  writeln();
  write('Ingrese codigo de tambo: ');
  readln(codTambo);
  posCodTambo := buscaTambo(VCod, N, codTambo);
  if posCodTambo <> 0 then
     begin
       writeln('Total entregado por el tambo ', VCod[posCodTambo], ': ', VTot[posCodTambo]);
       writeln('Promedio entregado por el tambo ', VCod[posCodTambo], ': ', VProm[posCodTambo]:5:2);
     end
  else
      writeln('No existe el tambo ingresado');
  readln();
end.

