program ejercicio16;

const
  maxElem = 100;

type
  TVector = array[1..maxElem] of integer;

procedure leerVector(var vector: TVector; var N: byte);
var
  i: byte;
begin
  repeat
    write('Ingrese cantidad de componentes del vector (N <= 100): ');
    readln(N);
  until (N <= 100);
  for i := 1 to N do
      begin
        write('Ingrese componente ', i, ' : ');
        readln(vector[i]);
      end;
end;

procedure eliminarCeros(var vector: TVector; var N: byte);
var
  i, j: byte;
begin
  j := 0;
  for i := 1 to N do
  begin
    if vector[i] <> 0 then
    begin
      j := j + 1;
      vector[j] := vector[i];
    end;
  end;
  N := j;
end;

procedure escribirVector(vector: TVector; N: byte);
var
  i: byte;
begin
  for i:=1 to N do
      write(vector[i], ' ');
  writeln();
end;


var
  vector: TVector;
  N: byte;

begin
  leerVector(vector,N);
  escribirVector(vector,N);
  eliminarCeros(vector,N);
  escribirVector(vector,N);
  readln();
end.

