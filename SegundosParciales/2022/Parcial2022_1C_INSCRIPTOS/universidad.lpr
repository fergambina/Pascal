program universidad;

uses
  SysUtils;

const
  maxProv = 23;
  maxRangoEtario = 9;

type
  st2 = string[2];
  st8 = string[8];
  st30 = string[30];
  TRegProv = record
    codProv: st2;
    nomProv: st30;
    distHaciaSede: real;      //es necesaria guardarla?.
  end;
  TMWord = array[1..maxProv, 1..maxRangoEtario] of word;
  TVTRegProv = array[1..maxProv] of TRegProv;
  TRegPuntoC = record
    codProv: st2;
    edadInicio: byte;
  end;
  TVTRegPuntoC = array[1..maxProv] of TRegPuntoC;

procedure leerProvincias(var VProvincias: TVTRegProv; var N: byte);
var
  arch: text;
  aux: char;
begin
  assign(arch, 'provincias.txt');
  reset(arch);
  N := 0;
  while not eof (arch) do
  begin
    N := N + 1;
    with VProvincias[N] do
      begin
      read(arch, codProv, aux);
      read(arch, nomProv);
      read(arch, distHaciaSede);
    end;
    readln(arch);
  end;
  close(arch);
end;

procedure inicializarTMWord(var mat: TMWord; N: byte);
var
  i, j: byte;
begin
  for i := 1 to N do
      for j := 1 to maxRangoEtario do //Cuando tengo cantidad de columnas que ya se de antemano puedo usar cte en lugar de M?
          mat[i,j] := 0;
end;

function buscarPosCodProv(VProvincias: TVTRegProv; N: byte; codProv: st2): byte;
begin
  if N > 0 then           //RESUELVO A LA IDA, YA QUE ES UNA BUSQUEDA.
  begin
    if VProvincias[N].codProv = codProv then
       buscarPosCodProv := N
    else
      buscarPosCodProv := buscarPosCodProv(VProvincias, N - 1, codProv);
  end
  else
      buscarPosCodProv := 0;
end;

function obtenerRangoEtario(edad: byte): byte;
begin
 case edad of
      10..19:  obtenerRangoEtario := 1;
      20..29:  obtenerRangoEtario := 2;
      30..39:  obtenerRangoEtario := 3;
      40..49:  obtenerRangoEtario := 4;
      50..59:  obtenerRangoEtario := 5;
      60..69:  obtenerRangoEtario := 6;
      70..79:  obtenerRangoEtario := 7;
      80..89:  obtenerRangoEtario := 8;
      90..99:  obtenerRangoEtario := 9;
      else
        obtenerRangoEtario := 0;
 end;
end;

procedure leerInscriptos(var matContInscriptos: TMWord; VProvincias: TVTRegProv; N: byte);
var
  arch: text;
  dni: st8;
  edad, posCodProv, rangoEtario: byte;
  codProv: st2;
  aux: char;
begin
  assign(arch, 'inscriptos.txt');
  reset(arch);
  inicializarTMWord(matContInscriptos, N);
  while not eof (arch) do
  begin
    readln(arch, dni, edad, aux, codProv);
    rangoEtario := obtenerRangoEtario(edad);
    posCodProv := buscarPosCodProv(VProvincias, N, codProv);
    if (posCodProv <> 0) and (rangoEtario <> 0) then
      matContInscriptos[posCodProv, rangoEtario] := matContInscriptos[posCodProv, rangoEtario] + 1;
  end;
  close(arch);
end;

procedure mostrarDatos(VProvincias: TVTRegProv; matContInscriptos: TMWord; N: byte);
var
  i, j: byte;
begin
  writeln('PROVINCIA':30, ' | ', 'RANGOS ETARIOS (10-99)':35);
  writeln(StringOfChar('-', 70));
  for i := 1 to N do
  begin
    write(VProvincias[i].nomProv:30, ' | ');
    for j := 1 to maxRangoEtario do
    begin
      write(matContInscriptos[i,j]:3, ' ');
    end;
    writeln;
  end;
end;

//PUNTO A

function obtenerCantRangosEtariosSinInscriptos(matContInscriptos: TMWord; posCodProv: byte): byte;
var
  j, cont: byte;
begin
 cont := 0;
 for j := 1 to maxRangoEtario do
     if matContInscriptos[posCodProv,j] = 0 then
        cont := cont + 1;
     obtenerCantRangosEtariosSinInscriptos := cont;
end;

//Punto B

function obtenerCantidadInscriptosEnElRango(matContInscriptos: TMWord; i ,rangoEtarioR, rangoEtarioT: byte): word;
var
  j: byte;
  acum: word;
begin
  acum := 0;
  for j := rangoEtarioR to rangoEtarioT do
      acum := acum + matContInscriptos[i,j];
  obtenerCantidadInscriptosEnElRango := acum;
end;


function obtenerPosCodProvMenorCantidadInscriptosEnElRango(matContInscriptos: TMWord; N, rangoEtarioR, rangoEtarioT: byte): byte;
var
  i, posMenorCantidad: byte;
  menorCantidad, cantInscriptosEnElRango: word;
begin
 menorCantidad := 9999;
 posMenorCantidad := 0;
 for i := 1 to N do
 begin
      cantInscriptosEnElRango := obtenerCantidadInscriptosEnElRango(matContInscriptos, i, rangoEtarioR, rangoEtarioT);
      if (cantInscriptosEnElRango <> 0) and (cantInscriptosEnElRango < menorCantidad) then
      begin
        menorCantidad := cantInscriptosEnElRango;
        posMenorCantidad := i;
      end;
 end;
 obtenerPosCodProvMenorCantidadInscriptosEnElRango := posMenorCantidad;
end;

//PUNTO C

function obtenerTotalInscriptos(matContInscriptos: TMWord; i, j, maxRangoEtario: byte): word;
begin
 if i = 0 then
    obtenerTotalInscriptos := 0
 else
 begin
   if j > 1 then
      obtenerTotalInscriptos := matContInscriptos[i,j] + obtenerTotalInscriptos(matContInscriptos, i, j - 1, maxRangoEtario)
   else
     obtenerTotalInscriptos := matContInscriptos[i,j] + obtenerTotalInscriptos(matContInscriptos, i - 1, maxRangoEtario, maxRangoEtario);
 end;
end;


procedure generarArreglo(matContInscriptos: TMWord; VProvincias: TVTRegProv; N: byte; var vec: TVTRegPuntoC; var K: byte);
var
  i, j: byte;
  totalInscriptos: word;
begin
 K := 0;
 totalInscriptos := obtenerTotalInscriptos(matContInscriptos, N, maxRangoEtario, maxRangoEtario);
 for i := 1 to N do
 begin
   for j := 1 to maxRangoEtario do
   begin
     if matContInscriptos[i,j] > (totalInscriptos*(10/100)) then
     begin
       K := K + 1;
       vec[K].codProv := VProvincias[i].codProv;
       case j of
       1: vec[K].edadInicio := 10;
       2: vec[K].edadInicio := 20;
       3: vec[K].edadInicio := 30;
       4: vec[K].edadInicio := 40;
       5: vec[K].edadInicio := 50;
       6: vec[K].edadInicio := 60;
       7: vec[K].edadInicio := 70;
       8: vec[K].edadInicio := 80;
       9: vec[K].edadInicio := 90;
       end;
     end;
   end;   //Fin recorrido por rangos etarios
 end; //Fin recorrido por prov
end;

procedure mostrarArreglo(vec: TVTRegPuntoC; K: byte);
var
  i: byte;
begin
 for i := 1 to K do
 begin
   writeln(vec[i].codProv, ' ', vec[i].edadInicio);
 end;
end;


var
  VProvincias: TVTRegProv;
  matContInscriptos: TMWord;
  N, posCodProv, edadR, edadT, rangoEtarioR, rangoEtarioT, K: byte;
  codProv: st2;
  vec: TVTRegPuntoC;

begin
  leerProvincias(VProvincias, N);
  leerInscriptos(matContInscriptos, VProvincias, N);
  mostrarDatos(VProvincias, matContInscriptos, N);
  writeln;
  write('Ingrese codigo de provincia: ');
  readln(codProv);
  codProv := upcase(codProv);
  posCodProv := buscarPosCodProv(VProvincias, N, codProv);
  if posCodProv = 0 then
     write('No existe una provincia con ese codigo')
  else
    begin
      writeln('==> Cantidad de rangos de etarios sin inscriptos en la provincia ', trim(VProvincias[posCodProv].nomProv), ' : ', obtenerCantRangosEtariosSinInscriptos(matContInscriptos, posCodProv));
    end;
  writeln;
  write('Ingrese edad de inicio de rango');
  readln(edadR);
  repeat
    write('Ingrese edad de fin de rango: ');
    readln(edadT);
  until (edadR <= edadT);
  rangoEtarioR := obtenerRangoEtario(edadR);
  rangoEtarioT := obtenerRangoEtario(edadT);
  writeln('==> Provincia con menos cantidad de inscriptos en el rango etario [', rangoEtarioR, ',', rangoEtarioT, '] :', VProvincias[obtenerPosCodProvMenorCantidadInscriptosEnElRango(matContInscriptos, N, rangoEtarioR, rangoEtarioT)].nomProv);
  writeln;
  generarArreglo(matContInscriptos, VProvincias, N, vec, K);
  mostrarArreglo(vec, K);
  readln;
end.

