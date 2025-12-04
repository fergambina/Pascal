program interpretes;

uses
  SysUtils;

const
  maxElem = 20;

type
  st10 = string[10];
  st6 = string[6];
  TVSt10 = array[1..maxElem] of st10;
  TVByte = array[1..maxElem] of byte;
  TVWord = array[1..maxElem] of word;
  TVReal = array[1..maxElem] of real;

procedure cargarInterpretes(var VIDInt: TVSt10; var VGenero, VCantDisp, VCantNoDisp: TVByte; var VDuracionTot: TVWord; var N: byte);
var
  arch: text;
  contrato, aux, disponible: char;
  interprete: st10;
  genero: byte;
  idTema: st6;
  duracion: word;
begin
  assign(arch, 'interpretes.txt');
  reset(arch);
  N := 0;
  while not eof(arch) do
  begin
    readln(arch, interprete, aux, genero, aux, contrato);
    if contrato = 'S' then
    begin
      N := N + 1;
      VIDInt[N] := interprete;
      VGenero[N] := genero;
      VCantDisp[N] := 0;
      VCantNoDisp[N] := 0;
      VDuracionTot[N] := 0;
      writeln('--- INTERPRETE ', N, ' ---');
      write('Ingrese tema: ');
      readln(idTema);
      while idTema <> 'ZZZ' do
      begin
        write('Ingrese duracion: ');
        readln(duracion);
        write('Esta disponible: ');
        readln(disponible);
        if disponible = 'S' then
        begin
          VCantDisp[N] := VCantDisp[N] + 1;
          VDuracionTot[N] := VDuracionTot[N] + duracion;
        end
        else
            VCantNoDisp[N] := VCantNoDisp[N] + 1;
        write('Ingrese tema: ');
        readln(idTema);
      end;
    end;
  end;
  close(arch);
end;

procedure mostrarInterpretes(
  VIDInt: TVSt10;
  VGenero, VCantDisp, VCantNoDisp: TVByte;
  VDuracionTot: TVWord;
  N: byte);
var
  i: byte;
begin
  writeln;
  writeln('---------------------------------------------------------------------------');
  writeln(' IdInterprete  | Genero | Disponibles | No Disponibles | Duracion Total (s)');
  writeln('---------------------------------------------------------------------------');
  for i := 1 to N do
    writeln(
      VIDInt[i]:12, ' | ',
      VGenero[i]:6, ' | ',
      VCantDisp[i]:11, ' | ',
      VCantNoDisp[i]:14, ' | ',
      VDuracionTot[i]:17
    );
  writeln('---------------------------------------------------------------------------');
end;

function interpreteGenero2o3ConMasTemasDisponibles(VIDInt: TVSt10; VGenero: TVByte; VCantDisp, VCantNoDisp: TVByte; N: byte): st10;
var
  i, idxMejor, totalTemasActual, maxTemas: byte;
  idMasTemas: st10;
begin
  idxMejor := 0;
  maxTemas := 0;
  for i := 1 to N do
    begin
      if ((VGenero[i] = 1) or (VGenero[i] = 2)) and (VCantNoDisp[i] = 0) then
      begin
         totalTemasActual := VCantNoDisp[i] + VCantDisp[N];
         if totalTemasActual > maxTemas then
         begin
           maxTemas := totalTemasActual;
           idxMejor := i;
         end;
      end;
    end;
  if idxMejor <> 0 then
     idMasTemas := VIDInt[idxMejor]
  else
    idMasTemas := 'N/E';
  interpreteGenero2o3ConMasTemasDisponibles := idMasTemas;
end;

function buscaInterprete(
  VIDInt: TVSt10;
  N: byte;
  interprete: st10
): byte;
var
  i: byte;
  target: string;
begin
  // Normalizo el nombre ingresado (elimino espacios y paso a mayúsculas)
  target := UpperCase(Trim(interprete));
  i := 1;
  // Recorro el vector comparando strings ya normalizados
  while (i <= N) and
        (UpperCase(Trim(VIDInt[i])) <> target) do
    i := i + 1;
  if i <= N then
    buscaInterprete := i
  else
    buscaInterprete := 0;
end;


procedure agregarTema(var VCantDisp: TVByte; var VDuracionTot: TVWord; duracion: word; posInterprete: byte);
begin
  VCantDisp[posInterprete] := VCantDisp[posInterprete] + 1;
  VDuracionTot[posInterprete] := VDuracionTot[posInterprete] + duracion;
end;

var
  VIDInt: TVSt10;
  VGenero, VCantDisp, VCantNoDisp: TVByte;
  VDuracionTot: TVWord;
  N, posInterprete: byte;
  mejorInterprete, interprete: st10;
  duracion: word;


begin
  cargarInterpretes(VIDInt, VGenero, VCantDisp, VCantNoDisp, VDuracionTot, N);
  if N > 0 then
    mostrarInterpretes(VIDInt, VGenero, VCantDisp, VCantNoDisp, VDuracionTot, N)
  else
    writeln('No se cargó ningún intérprete con contrato.');
  mejorInterprete := interpreteGenero2o3ConMasTemasDisponibles(VIdInt, VGenero, VCantDisp, VCantNoDisp, N);
  if mejorInterprete <> 'N/E' then
      writeln('Interprete con todos los temas disponibles del género 2 o 3 con más temas grabados: ', mejorInterprete)
  else
      writeln('No hay intérpretes del género 2 o 3 con todos los temas disponibles.');
  write('Ingrese interprete: ');
  readln(interprete);
  posInterprete := buscaInterprete(VIDInt, N, interprete);
  if posInterprete <> 0 then
  begin
       repeat
         write('Ingrese duracion del tema nuevo: ');
         readln(duracion);
       until duracion > 0;
       agregarTema(VCantDisp, VDuracionTot, duracion, posInterprete);
  end
  else
      writeln('No existe el interprete');
  mostrarInterpretes(VIDInt, VGenero, VCantDisp, VCantNoDisp, VDuracionTot, N);
  readln();
end.

