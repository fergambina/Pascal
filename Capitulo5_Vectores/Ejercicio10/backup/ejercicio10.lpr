program ejercicio10;

const
  maxElem = 100;

type
  TV = array[1..maxElem] of integer;

procedure leerVector(var vec: TV; var N: byte);
var
  i: byte;
begin
  repeat
    write('Ingrese cantidad de componentes del vector (N<=100): ');
    readln(N);
  until (N <= 100);
  for i :=1 to N do
      begin
        write('Ingrese componente ', i, ' : ');
        readln(vec[i]);
      end;
end;

procedure generarParalelos(vec: TV; N: byte; var vSuma, vCont: TV; var K: byte);
var
  i: byte;
  enConjunto: boolean;
  suma, cont: word;
begin
  K := 0;
  suma := 0;
  cont := 0;
  enConjunto := false;
  for i := 1 to N do
  begin
    if vec[i] < 0 then
       if enConjunto then
          begin
            K := K + 1;
            vSuma[K] := suma;
            vCont[K] := cont;
            enConjunto := false;
            suma := 0;
            cont := 0;
          end
       else
           enConjunto := true
    else
      if enConjunto then
         begin
           suma := suma + vec[i];
           cont := cont + 1;
         end;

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

var
  vec, suma, cont: TV;
  N, K: byte;

begin
  leerVector(vec,N);
  writeln('Vector original: ');
  escribirVector(vec,N);
  generarParalelos(vec,N,suma,cont,K);
  writeln('Vector Suma: ');
  escribirVector(suma,K);
  writeln('Vector Contador: ');
  escribirVector(cont,K);
  readln();
end.

