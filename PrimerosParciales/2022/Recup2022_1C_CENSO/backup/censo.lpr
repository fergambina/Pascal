program censo;

const
  maxElem = 23;

type
  st8 = string[8];
  st30 = string[30];
  st2 = string[2];
  TVSt2 = array[1..maxElem] of st2;
  TVSt30 = array[1..maxElem] of st30;
  TVChar = array[1..maxElem] of char;
  TVWord = array[1..maxElem] of word;

procedure cargarProv(var VCod: TVSt2; var VNombre: TVSt30; var VRegion: TVChar; var VCantCenso2010: TVWord; var N: byte);
var
  arch: text;
  aux: char;
begin
  assign(arch, 'provincias.txt');
  reset(arch);
  N := 0;
  while not eof(arch) do
  begin
    N := N + 1;
    readln(arch, VCod[N], aux, VNombre[N], aux, VRegion[N], VCantCenso2010[N]);
  end;
  close(arch);
end;

function buscaCodigo(VCod: TVSt2; N: byte; codigo: st2): byte;
var
  i: byte;
begin
  i := 1;
  while (i <= N) and (VCod[i] <> codigo) do
        i := i + 1;
  if (i <= N) then
     buscaCodigo := i
  else
    buscaCodigo := 0;
end;

procedure inicializarTVWord(var v: TVWord; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
      v[i] := 0;
end;


procedure cargarCenso(VCod: TVSt2; N: byte; var VCantHab, VIngresoTotal, VCantViviendas: TVWord);
var
  arch: text;
  cpte: st8;
  digital, aux: char;
  codProv: st2;
  cantHab, posCodProv: byte;
  ingreso: word;
begin
  inicializarTVWord(VCantViviendas, N);
  inicializarTVWord(VCantHab, N);
  inicializarTVWord(VIngresoTotal, N);
  assign(arch, 'censo.txt');
  reset(arch);
  while not eof(arch) do
  begin
    read(arch, cpte, aux, digital);
    codProv := cpte[7] + cpte[8];
    posCodProv := buscaCodigo(VCod, N, codProv);
    if (digital = 'S') and (posCodProv <> 0) then
    begin
          readln(arch, cantHab, ingreso);
          VCantViviendas[posCodProv] := VCantViviendas[posCodProv] + 1;
          VCantHab[posCodProv] := VCantHab[posCodProv] + cantHab;
          VIngresoTotal[posCodProv] := VIngresoTotal[posCodProv] + ingreso;
    end
    else
        readln(arch);
  end;
  close(arch);
end;


procedure mostrarVectoresCargados(VCod: TVSt2; VNombre: TVSt30; VRegion: TVChar; VCantHab, VCantViviendas, VCenso2010, VIngresoTotal: TVWord; N: byte);
var
  i: byte;
begin
  writeln('--- Datos por Provincia ---');
  for i := 1 to N do
  begin
    writeln('Provincia: ', VNombre[i]);
    writeln('  Codigo      : ', VCod[i]);
    writeln('  Region      : ', VRegion[i]);
    writeln('  Censo 2010  : ', VCenso2010[i]);
    writeln('  Habitantes  : ', VCantHab[i]);
    writeln('  Viviendas   : ', VCantViviendas[i]);
    writeln('  Ingreso total: ', VIngresoTotal[i]);
    writeln;
  end;
end;

//Punto A

procedure cantHabPorRegion(VRegion: TVChar; VCantHab: TVWord; N: byte);
var
  totC, totS, totN: word;
  i: byte;
begin
  totC := 0;
  totS := 0;
  totN := 0;
  for i := 1 to N do
      case VRegion[i] of
      'C' : totC := totC + VCantHab[i];
      'S' : totS := totS + VCantHab[i];
      'N' : totN := totN + VCantHab[i];
      end;
  writeln('Norte: ', totN);
  writeln('Sur: ', totS);
  writeln('Centro: ', totS);
end;

function posProvMayorIngresoPromPorVivienda(VIngresoTotal, VCantViviendas: TVWord; N: byte): byte;
var
  i, posMayorIngresoProm: byte;
  mayorIngresoProm, ingresoPromedio: real;
begin
  posMayorIngresoProm := 1;
  mayorIngresoProm := VIngresoTotal[1]/VCantViviendas[1];
  for i := 2 to N do
  begin
    if VCantViviendas[i] <> 0 then
       ingresoPromedio := VIngresoTotal[i] / VCantViviendas[i]
    else
      ingresoPromedio := 0;
    if ingresoPromedio > mayorIngresoProm then
       begin
             mayorIngresoProm := ingresoPromedio;
             posMayorIngresoProm := i;
       end;
  end;
  posProvMayorIngresoPromPorVivienda := posMayorIngresoProm;
end;

function calcularSubsidio(posCodProv: byte; VCantHab, VIngresoTotal, VCantCenso2010: TVWord): real;
begin
  if VCantHab[posCodProv] > VCantCenso2010[posCodProv] then
     calcularSubsidio := VIngresoTotal[posCodProv] * 0.10
  else
    calcularSubsidio := 0.0;
end;

var
  VCod: TVSt2;
  VCantHab, VIngresoTotal, VCantViviendas, VCantCenso2010: TVWord;
  VNombre: TVSt30;
  VRegion: TVChar;
  N, posCodProv: byte;
  codProv: st2;

begin
  cargarProv(VCod, VNombre, VRegion, VCantCenso2010, N);
  cargarCenso(VCod, N, VCantHab, VIngresoTotal, VCantViviendas);
  mostrarVectoresCargados(VCod, VNombre, VRegion, VCantHab, VCantViviendas, VCantCenso2010, VIngresoTotal, N);
  writeln();
  cantHabPorRegion(VRegion, VCantHab, N);
  writeln();
  writeln('Provincia con mayor ingreso promedio por vivienda: ', VNombre[posProvMayorIngresoPromPorVivienda(VIngresoTotal, VCantViviendas, N)]);
  writeln();
  write('Ingrese codigo de pronvicia: ');
  readln(codProv);
  posCodProv := buscaCodigo(VCod, N, codProv);
  if posCodProv <> 0 then
       writeln('Subsidio para ', VNombre[posCodProv], ': $', calcularSubsidio(posCodProv, VCantHab, VIngresoTotal, VCantCenso2010):5:2, ' mil')
  else
      writeln('No existe esa provincia');
  readln();
end.

