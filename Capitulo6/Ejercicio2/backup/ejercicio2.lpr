program ejercicio2;

const
  maxFilas = 10;
  maxColumnas = 10;

type
  st15 = string[15];
  TVSt15 = array[1..maxFilas] of st15;
  TMReal = array[1..maxFilas, 1..maxColumnas] of real;

procedure cargarAlumnos(var VNom: TVSt15; var MNotas: TMReal; var N, K: byte);
var
  arch: text;
  j: byte;
begin
  N := 0;
  assign(arch, 'datos.txt');
  reset(arch);
  readln(arch, K);   //Debo hacer un if not eof(arch)?
  while not eof(arch) do
  begin
    N := N + 1;
    read(arch, VNom[N]);
    for j := 1 to K do
    begin
      read(arch, MNotas[N,j])
    end;
    readln(arch);
  end;
  close(arch);
end;

procedure mostrarNotasAlumnos(VNom: TVSt15; MNotas: TMReal; N, K: byte);
var
  i, j: byte;
begin
  for i := 1 to N do
  begin
    write(VNom[i]);
    for j := 1 to K do
        write(MNotas[i,j]:5:2);
    writeln();
  end;
end;

function aproboTodo(MNotas: TMReal; i, K: byte): boolean;
var
  j: byte;
begin
    j := 1;
    while (j < K) and (MNotas[i,j] >= 5) do
          j := j + 1;
    if MNotas[i,j] >= 5 then
       aproboTodo := true
    else
      aproboTodo := false;
end;

procedure listadoAprobados(VNom: TVSt15; MNotas: TMReal; N, K: byte);
var
  i: byte;
begin
  for i := 1 to N do
  begin
    if aproboTodo(MNotas, i, K) then
       write(VNom[i]);
  end;
  writeln();
end;

function promedioNotas(MNotas: TMReal; i, K: byte): real;
var
  j: byte;
  sumaNotas: real;
begin
  sumaNotas := 0;
  for j := 1 to K do
      sumaNotas := sumaNotas + MNotas[i,j];
  if K > 0 then
     promedioNotas := sumaNotas / K
  else
    promedioNotas := 0;
end;

procedure determinarSituacion(VNom: TVSt15; MNotas: TMReal; N, K: byte; var VPromocionados: TVSt15; var P: byte);
var
  i: byte;
  prom: real;
begin
  P := 0;
  for i := 1 to N do
  begin
    prom := promedioNotas(MNotas, i, K);
    if (prom >= 7) then
    begin
      P := P + 1;
      VPromocionados[P] := VNom[i];
      writeln(VNom[i], ' promciona');
    end
    else
        if (prom >= 5) and (prom < 7) and aproboTodo(MNotas, i, K) then
           writeln(VNom[i], ' habilita')
        else
          writeln(VNom[i], ' desaprueba')
  end;
end;

procedure escribirTVSt15(vector: TVSt15; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
      write(vector[i]);
  writeln();
end;

var
  MNotas: TMReal;
  VNom, VPromocionados: TVSt15;
  N, K, P: byte;

begin
  cargarAlumnos(VNom, MNotas, N, K);
  mostrarNotasAlumnos(VNom, MNotas, N, K);
  writeln();
  writeln('---Listado de alumnos que aprobaron los ', K, ' parciales');
  listadoAprobados(VNom, MNotas, N, K);
  writeln();
  determinarSituacion(VNom, MNotas, N, K, VPromocionados, P);
  writeln();
  writeln('---Alumnos promocionados---');
  escribirTVSt15(VPromocionados, P);
  readln();
end.

