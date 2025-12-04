program pacientes;

const
  maxElem = 50;

type
  st10 = string[10];
  TVSt10 = array[1..maxElem] of st10;
  TVByte = array[1..maxElem] of byte;

procedure cargarPacientes(var VNom: TVSt10; var VEdad, VRiesgo: TVByte; var N: byte);
var
  arch: text;
  pMin, pMax: word;
  carAnterior, carActual, aux: char;
  cantCar: byte;
begin
  assign(arch, 'pacientes.txt');
  reset(arch);
  N := 0;
  while not eof (arch) do
  begin
    read(arch, pMax, pMin);
    if ((pMin > 90) and (pMax > 140)) or ((pMin < 65) and (pMax < 100)) or (pMax - pMin < 25) then
    begin
      N := N + 1;
      cantCar := 0;
      VNom[N] := '';
      carAnterior := ' ';
      read(arch, aux, carActual);
      while carActual <> '.' do
      begin
        cantCar := cantCar + 1;
        if ((carAnterior = '#') or (carAnterior = '&') or (carAnterior = '%')) then
           VNom[N] := VNom[N] + carActual;
        carAnterior := carActual;
        read(arch, carActual);
      end;
      VEdad[N] := 5*cantCar;
      VRiesgo[N] := pMax - pMin;
      readln(arch);
    end
    else
        readln(arch);
  end;
  close(arch);
end;

procedure mostrarPacientes(VNom: TVSt10; VEdad, VRiesgo: TVByte; N: byte);
var
  i: byte;
begin
  writeln('NOMBRE      EDAD    RIESGO');
  writeln('----------------------------');
  for i := 1 to N do
    writeln(VNom[i]:10, VEdad[i]:8, VRiesgo[i]:9);
end;

function diferenciaProm(VEdad, VRiesgo: TVByte; N, E1, E2: byte): real;
var
  i, cont, acumRiesgo: byte;
begin
  cont := 0;
  acumRiesgo := 0;
  for i := 1 to N do
  begin
    if (VEdad[i] >= E1) and (VEdad[i] <= E2) then
    begin
      cont := cont + 1;
      acumRiesgo := acumRiesgo + VRiesgo[i];
    end;
  end;
  if cont > 0 then
     diferenciaProm := acumRiesgo / cont
  else
    diferenciaProm := 0;
end;

function posMaximaDiferencia(VRiesgo: TVByte; N: byte): byte;
var
  i, posMax: byte;
begin
  posMax := 1;
  for i := 2 to N do
  begin
    if VRiesgo[i] > VRiesgo[posMax] then
       posMax := i;
  end;
  posMaximaDiferencia := posMax;
end;

function cantPacientesMenosXPorcRespectoMax(VRiesgo: TVByte; N: byte; X: byte): byte;
var
  i, contador: byte;
  maxRiesgo: byte;
  umbral: real;
begin
  maxRiesgo := VRiesgo[posMaximaDiferencia(VRiesgo, N)];
  umbral := maxRiesgo * (1 - X / 100);  // umbral mínimo aceptado
  contador := 0;
  for i := 1 to N do
    if VRiesgo[i] >= umbral then
      contador := contador + 1;
  cantPacientesMenosXPorcRespectoMax := contador;
end;



var
  VNom: TVSt10;
  VEdad, VRiesgo: TVByte;
  N, E1, E2, X, cantBajoPorcentaje: byte;

begin
  cargarPacientes(VNom,VEdad, VRiesgo, N);
  mostrarPacientes(VNom, VEdad, VRiesgo, N);
  writeln();
  repeat
    write('Ingrese un rango de edades [E1, E2]; ');
    readln(E1, E2);
  until (E1 > 0) and (E2 > E1);
  writeln('La diferencia promedio entre las presiones para el rango de edades ingresado es: ', diferenciaProm(VEdad, VRiesgo, N, E1, E2):5:2);
  writeln();
  writeln('--DATOS DE LA PERSONA QUE TIENE MAXIMA DIFERENCIA--');
  writeln('Nombre: ', VNom[posMaximaDiferencia(VRiesgo, N)]);
  writeln('Edad: ', VEdad[posMaximaDiferencia(VRiesgo, N)]);
  writeln();
  repeat
    write('Ingrese porcentaje X: ');
    readln(X);
  until X > 0;
  writeln('Cantidad de pacientes cuya diferencia es al menos el ', 100 - X, '% del máximo: ',
        cantPacientesMenosXPorcRespectoMax(VRiesgo, N, X));

  readln();
end.

