program ejercicio14;

const
  maxElem = 20;

type
  st7 = string[7];
  TVSt7 = array[1..maxElem] of st7;
  TVReal = array[1..maxElem] of real;

procedure generarRecaudacion(var patentes: TVSt7; var totalRecaudado: TVReal; var N: byte);
var
  arch: text;
begin
  assign(arch, 'datos.txt');
  reset(arch);
  N := 0;
  while not eof(arch) do
  begin
    N := N + 1;
    read(arch, patentes[N], totalRecaudado[N]);
  end;
  close(arch);
end;

function promedioRecaudadoPorAuto(totalRecaudado: TVReal; N: byte): real;
var
  i: byte;
  suma: real;
begin
  suma := 0;
  for i := 1 to N do
      suma := suma + totalRecaudado[i];
  promedioRecaudadoPorAuto := suma / N;
end;

procedure patentesQueSuperanX(patentes: TVSt7; totalRecaudado: TVReal; N: byte; X: real);
var
  i: byte;
begin
  writeln('Las patentes que superan ', X, ' son: ')
  for i := 1 to N do
      if totalRecaudado[i] > X then
           write(patentes[i], ' ');
end;

function patenteQueRecaudoMenos(patentes: TVSt7; totalRecaudado: TVReal; N: byte): st7;
var
  i: integer;
  menorRecaudacion: real;
  patenteMenorRecaudacion: st7;
begin
  i := 1
  menorRecaudacion := totalRecaudado[i];
  patenteMenorRecaudacion := patentes[i]
  for i := 2 to N do
      if totalRecaudado[i] < menorRecaudacion then
           begin
             menorRecaudacion := totalRecaudado[i];
             patenteMenorRecaudacion := patentes[i];
           end;

  patenteQueRecaudoMenos := patenteMenorRecaudacion;
end;


begin
end.

