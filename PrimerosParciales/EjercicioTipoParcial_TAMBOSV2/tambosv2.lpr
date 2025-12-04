program tambosv2;

const
  maxElem = 20;

type
  st4 = string[4];
  TVSt4 = array[1..maxElem] of st4;
  TVByte = array[1..maxElem] of byte;
  TVWord = array[1..maxElem] of word;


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

procedure cargarTambos(var VCod: TVSt4; var VTot: TVWord; var VEntregas: TVByte; var N: byte);
var
  arch: text;
  codTambo: st4;
  dia, posTambo: byte;
  litrosEntregados: word;
begin
  assign(arch, 'tambos.txt');
  reset(arch);
  N := 0;
  while not eof(arch) do
  begin
    read(arch, codTambo);
    posTambo := buscaTambo(VCod, N, codTambo);
    if posTambo = 0 then
       begin
         N := N + 1;
         VCod[N] := codTambo;
         read(arch, dia, litrosEntregados);
         VTot[N] := litrosEntregados;
         VEntregas[N] := 1;
       end
    else
        begin
          read(arch, dia, litrosEntregados);
          VTot[posTambo] := VTot[posTambo] + litrosEntregados;
          VEntregas[posTambo] := VEntregas[posTambo] + 1;
        end;
    readln(arch);
  end;
  close(arch);
end;

procedure mostrarDatosTambos(VCod: TVSt4; VTot: TVWord; VEntregas: TVByte; N: byte);
var
  i: byte;
begin
  writeln('Codigo   Total   Entregas');
  for i := 1 to N do
    writeln(VCod[i]:6, VTot[i]:8, VEntregas[i]:8);
end;

var
  VCod: TVSt4;
  VTot: TVWord;
  VEntregas: TVByte;
  N: byte;

begin
  cargarTambos(VCod, VTot, VEntregas, N);
  mostrarDatosTambos(VCod, VTot, VEntregas, N);
  readln();
end.


//Lo demas es igual al otro ejercicio de tambos.
