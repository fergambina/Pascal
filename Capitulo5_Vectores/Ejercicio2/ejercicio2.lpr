program ejercicio2;

const
  maxElem = 100;

type
  TVector = array[1..maxElem] of integer;

procedure leerVectores(var vecPar, vecImpar: TVector; var nPar, nImpar: byte);
var
  arch: text;
  num: integer;
begin
  nPar := 0;
  nImpar := 0;
  assign(arch, 'numeros.txt');
  reset(arch);
  while not eof(arch) do
  begin
    read(arch, num);
    if num <> 0 then
      if num mod 2 = 0 then
         begin
           nPar := nPar + 1;
           vecPar[nPar] := num;
         end
      else
          begin
            nImpar := nImpar + 1;
            vecImpar[nImpar] := num;
          end;
  end;
  close(arch);
end;

procedure escribirVector(vector: TVector; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
      write(vector[i], ' ');
end;

var
  vecPar, vecImpar: TVector;
  nPar, nImpar: byte;

begin
  leerVectores(vecPar,vecImpar,nPar,nImpar);
  writeln('El vector de elementos pares es: ');
  escribirVector(vecPar,nPar);
  writeln();
  writeln('El vector de elementos impares es: ');
  escribirVector(vecImpar,nImpar);
  writeln();
  readln();
end.

