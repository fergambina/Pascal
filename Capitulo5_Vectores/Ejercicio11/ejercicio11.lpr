program ejercicio11;

const
  maxElem = 10;

type
  st20 = string[20];
  TVSt20 = array[1..maxElem] of st20;
  TVByte = array[1..maxElem] of byte;

procedure generarCompetidores(var VCompetidores: TVSt20; var VLanzamiento1, VLanzamiento2: TVByte; var N: byte);
var
  i: byte;
begin
  repeat
    write('Ingrese cantidad de competidores (N<=20): ');
    readln(N);
  until (N <= 20);
  for i := 1 to N do
  begin
    write('Ingrese el nombre del competidor ', i,' : ');
    readln(VCompetidores[i]);
    repeat
      write('Ingrese puntaje del primer lanzamiento: ');
      readln(VLanzamiento1[i]);
    until (VLanzamiento1[i] <= 10);
    repeat
      write('Ingrese puntaje del segundo lanzamiento: ');
      readln(VLanzamiento2[i]);
    until (VLanzamiento2[i] <= 10);
  end;
end;

function superanAlPrimerLanzamiento(VLanzamiento1, VLanzamiento2: TVByte; N: byte): byte;
var
  i, cont: byte;
begin
  cont := 0;
  for i := 1 to N do
      if VLanzamiento2[i] > VLanzamiento1[i] then
         cont := cont + 1;
  superanAlPrimerLanzamiento := cont;
end;

function competidorMejorMarca(VCompetidores: TVSt20; VLanzamiento1, VLanzamiento2: TVByte; N: byte): st20;
var
  i, mejorMarca, marcaActual: byte;
  nombreMejorMarca: st20;
begin
  mejorMarca := 0;
  for i := 1 to N do
  begin
    marcaActual := VLanzamiento1[i] + VLanzamiento2[i];
    if marcaActual > mejorMarca then
       begin
         mejorMarca := marcaActual;
         nombreMejorMarca := VCompetidores[i];
       end;
  end;
  competidorMejorMarca := nombreMejorMarca;
end;

procedure pasanASemifinal(VCompetidores: TVSt20; VLanzamiento1, VLanzamiento2: TVByte; N: byte; X: byte; var VSemifinal: TVSt20; var K: byte);
var
  i: byte;
begin
  K := 0;
  for i := 1 to N do
  begin
    if (VLanzamiento1[i] > X) or (VLanzamiento2[i] > X)  then
       begin
         K := K + 1;
         VSemifinal[K] := VCompetidores[i];
       end;
  end;
end;

procedure escribirVectorSt20(vec: TVSt20; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
      write(vec[i], ' ');
  writeln();
end;

procedure escribirVectorByte(vec: TVByte; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
      write(vec[i], ' ');
  writeln();
end;

var
  nombresCompetidores, semifinal: TVSt20;
  lanzamiento1, lanzamiento2: TVByte;
  N, X, K: byte;


begin
  generarCompetidores(nombresCompetidores, lanzamiento1, lanzamiento2, N);
  writeln(' ');
  writeln(superanAlPrimerLanzamiento(lanzamiento1, lanzamiento2, N), ' competidores superaron al 1er lanzamiento con el 2do lanzamiento.');
  writeln(competidorMejorMarca(nombresCompetidores,lanzamiento1,lanzamiento2,N),' realizo la mejor marca');
  writeln(' ');
  repeat
    write('Ingrese marca minima para pasar a semifinal: ');
    readln(X);
  until (X <= 10);
  pasanASemifinal(nombresCompetidores,lanzamiento1,lanzamiento2,N,X,semifinal,K);
  writeln('Competidores: ');
  escribirVectorSt20(nombresCompetidores,N);
  writeln(' ');
  writeln('Pasan a semfinal: ');
  escribirVectorSt20(semifinal,K);
  readln();
end.

