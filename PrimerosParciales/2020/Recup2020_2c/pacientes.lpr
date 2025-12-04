program pacientes;

const
  maxElem = 50;

type
  st6 = string[6];
  TVSt6 = array[1..maxElem] of st6;
  TVReal = array[1..maxElem] of real;

procedure cargarPacientes(var VCodPaciente: TVSt6;  var VIGG, VIGM: TVReal; var N: byte);
var
  arch: text;
  codPaciente: st6;
  posInsert, i: byte;
  IGG, IGM: real;
  resPCR, aux: char;
begin
  assign(arch, 'hisopados.txt');
  reset(arch);
  N := 0;
  while not eof (arch) do
  begin
    read(arch, codPaciente, aux, resPCR);
    if resPCR = 'S' then
    begin
      readln(arch, IGG, IGM);
      posInsert := 1;
      while (posInsert <= N) and (VIGG[posInsert] > IGG) do
            posInsert := posInsert + 1;
      N := N + 1;
      for i := N downto posInsert + 1 do
      begin
        VCodPaciente[i] := VCodPaciente[i - 1];
        VIGG[i] := VIGG[i - 1];
        VIGM[i] := VIGM[i - 1];
      end;
      VCodPaciente[posInsert] := codPaciente;
      VIGG[posInsert] := IGG;
      VIGM[posInsert] := IGM;
    end
    else
        readln(arch);
  end;
  close(arch);
end;

function cantPacientesSuperanX(VIGG, VIGM: TVReal; N: byte; X, Y: real): byte;
var
  cont, i: byte;
begin
  cont := 0;
  for i := 1 to N do
  begin
    if (VIGG[i] > X) and (VIGM[i] > Y) then
       cont := cont + 1;
  end;
  cantPacientesSuperanX := cont;
end;

function buscaPaciente(VCodPaciente: TVSt6; N: byte; codPaciente: st6): byte;
var
  i: byte;
begin
  i := 1;
  while (i <= N) and (VCodPaciente[i] <> codPaciente) do
        i := i + 1;
  if (i <= N) then
     buscaPaciente := i
  else
    buscaPaciente := 0;
end;

procedure informarDatosPaciente(VIGG, VIGM: TVReal; posPaciente: byte);
begin
  writeln('IGG: ', VIGG[posPaciente]:5:2);
  writeln('IGM: ', VIGM[posPaciente]:5:2);
end;

function porcPacientesIGMSup(VIGG, VIGM: TVReal; N: byte): real;
var
  i, contIGMSup: byte;
begin
  contIGMSup := 0;
  for i := 1  to N do
      if VIGM[i] > VIGG[i] then
         contIGMSup := contIGMSup + 1;
  if N > 0 then
     porcPacientesIGMSup := (contIGMSup / N)*100
  else
    porcPacientesIGMSup := 0;
end;

procedure mostrarPacientes(VCodPaciente: TVSt6; VIGG, VIGM: TVReal; N: byte);
var
  i: byte;
begin
  writeln('--- Lista de pacientes con PCR positivo ---');
  writeln('Código   IGG     IGM');
  for i := 1 to N do
    writeln(VCodPaciente[i]:6, '  ', VIGG[i]:5:2, '  ', VIGM[i]:5:2);
end;


var
  VCodPaciente: TVSt6;
  VIGG, VIGM: TVReal;
  X, Y: real;
  N, posPaciente: byte;
  codPaciente: st6;

begin
  cargarPacientes(VCodPaciente, VIGG, VIGM, N);
  mostrarPacientes(VCodPaciente, VIGG, VIGM, N);
  writeln();
  writeln('Ingrese umbral de igg: ');
  readln(X);
  writeln('Ingrese umbral de igm: ');
  readln(Y);
  writeln('Cantidad de pacientes que superaron ', X:5:2, ' en igg y que tambien superaron ', y:5:2, ' en igm: ', cantPacientesSuperanX(VIGG, VIGM, N, X, Y));
  write('Ingrese codigo del paciente: ');
  readln(codPaciente);
  posPaciente := buscaPaciente(VCodPaciente, N, codPaciente);
  if posPaciente <> 0 then
     informarDatosPaciente(VIGG, VIGM, posPaciente)
  else
    writeln('No existe dicho paciente');
  writeln('Porcentaje de pacientes que han obtenido un IGM superior al IGG: ', porcPacientesIGMSup(VIGG, VIGM, N):5:2);
  readln();
end.

