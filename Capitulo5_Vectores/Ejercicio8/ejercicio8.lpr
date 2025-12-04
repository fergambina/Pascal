program ejercicio8;

const
  maxElem = 100;

type
  TV = array[1..maxElem] of integer;

 procedure leerVector(var vec: TV; var N: byte);
 var
   i: byte;
   actual, anterior: integer;
 begin
   repeat
     write('Ingrese cantidad de componentes del vector (N<=100): ');
     readln(N);
   until (N <= maxElem);
   anterior := -9999;
   for i := 1 to N do
   begin
     repeat
       write('Ingrese elemento ', i, ' : ');
       readln(actual);
     until (actual >= anterior);
     vec[i] := actual;
     anterior := actual;
   end;
 end;

procedure escribirVector(vec: TV; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
      write(vec[i], ' ');
  writeln();
end;

procedure generarVectorFrecuencia(vec1: TV; N: byte; var vec2: TV; var M: byte);
var
  i, cont: byte;
  anterior, actual: integer;
begin
  i := 1;
  cont := 1;
  M := 0;
  anterior := vec1[i];
  for i := 2 to N do
  begin
    actual := vec1[i];
    if anterior = actual then
       cont := cont + 1
    else
      begin
        M := M + 1;
        vec2[M] := cont;
        cont := 1
      end;
    anterior := actual;
    if i >= N then
       begin
         M := M + 1;
         vec2[M] := cont
       end;
  end;
end;

var
  vec, vecFrecuencia: TV;
  N, M: byte;

begin
  leerVector(vec,N);
  writeln('Vector: ');
  escribirVector(vec,N);
  generarVectorFrecuencia(vec,N,vecFrecuencia,M);
  writeln('Vector frecuencia: ');
  escribirVector(vecFrecuencia,M);
  readln();
end.

