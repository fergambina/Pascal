program municipalidadlocalidadturistica;

uses
sysutils;

const
  maxTrimestre = 4;
  maxAnios = 10;

type
  st15 = string[15];
  TMWord = array[1..maxAnios, 1..maxTrimestre] of word;
  TRegEscala = record
    escala: st15;
    topeMaximo: real;
  end;
  TVTRegEscalas = array[1..maxAnios] of TRegEscala;
  TRegPuntoA = record
    anio: word;
    totMayores, totMenores: word;
  end;
  TVTRegPuntoA = array[1..maxAnios] of TRegPuntoA;

  procedure leerEscalas(var VEscalas: TVTRegEscalas; var K: byte);
  var
    arch: text;
  begin
    assign(arch, 'escalas.txt');
    reset(arch);
    K := 0;
    while not eof (arch) do
    begin
      K := K + 1;
      readln(arch, VEscalas[K].escala, VEscalas[K].topeMaximo);
    end;
    close(arch);
  end;

procedure leerTuristas(var matMayoresDeEdad, matMenoresDeEdad: TMWord; var N: byte);
var
  arch: text;
  i, j: byte;
begin
  assign(arch, 'turistas.txt');
  reset(arch);
  readln(arch, N);
  for i := 1 to N do
  begin
    for j := 1 to maxTrimestre do
        read(arch, matMayoresDeEdad[i,j]);
    for j := 1 to maxTrimestre do
        read(arch, matMenoresDeEdad[i,j]);
    readln(arch);
  end;
  close(arch);
end;

procedure mostrarDatos(VEscalas: TVTRegEscalas; K: byte;
                       matMayoresDeEdad, matMenoresDeEdad: TMWord; N: byte);
var
  i, j: byte;
begin
  writeln('--- ESCALAS ---');
  for i := 1 to K do
  begin
    writeln('Anio ', i, ': ', VEscalas[i].descripcion, ' - Tope maximo: ', VEscalas[i].topeMaximo:5:2);
  end;

  writeln;
  writeln('--- DATOS DE TURISTAS ---');
  for i := 1 to N do
  begin
    writeln('Anio ', i, ':');
    write('  Mayores de edad: ');
    for j := 1 to maxTrimestre do
      write(matMayoresDeEdad[i, j], ' ');
    writeln;

    write('  Menores de edad: ');
    for j := 1 to maxTrimestre do
      write(matMenoresDeEdad[i, j], ' ');
    writeln;
  end;
end;


//PUNTO A

function buscarPosCodEscala(VEscalas: TVTRegEscala; K: byte; escala: st15): byte;
var
  i: byte;
begin
  i := 1;
  while (i <= N) and (VEscalas[K].escala <> escala) do
        i := i + 1;
  if (i <= N) then
     buscarPosCodEscala := i
  else
    buscarPosCodEscala := 0;
end;

function cumpleCondicion(matMenores, matMayores: TMWord; i: byte; VEscalas: TVTRegEscala. K: byte; topeMaximo: real): boolean;
var
  j: byte;
  totTuristas: real;
begin
  totTuristas := 0;
  for j := 1 to maxTrimestre do
  begin
    totTuristas := totTuristas + matMenores[i,j] + matMayores[i,j];
  end;
  if totTuristas >= topeMaximo then
     cumpleCondicion := true
  else
    cumpleCondicion := false;
end;



procedure generarArreglo(var vec: TVTRegPuntoA; var P: byte; matMayores, matMenores: TMWord; N: byte; VEscalas: TVTRegEscala; K: byte; escala: st15);
var
  i: byte;
  topeMaximo: real;
begin
  posCodEscala := buscarPosCodEscala(VEscalas, K, escala);
  topeMaximo := VEscalas[posCodEscala].topeMaximo;
  for i := 1 to N do
  begin
     if cumpleCondicion(matMenores, matMayores, i, VEscalas, K, topeMaximo) then
     begin
       P := P + 1;
       case i of
       1: vec[P].anio := 2021;
       2: vec[P].anio := 2020;
       3: vec[P].anio := 2019;
       4: vec[P].anio := 2018;
       5: vec[P].anio := 2017;
       vec[P].totMayores :=
     end;
  end;
end;



var
  VEscalas: TVTRegEscalas;
  K, N: byte;
  matMayoresDeEdad, matMenoresDeEdad: TMWord;
  escala: st15;

begin
  leerEscalas(VEscalas, K);
  leerTuristas(matMayoresDeEdad, matMenoresDeEdad, N);
  mostrarDatos(VEscalas, K, matMayoresDeEdad, matMenoresDeEdad, N);
  write('Ingrese escala: ');
  readln(escala);
  readln;
end.

