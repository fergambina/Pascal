program ejercicio7;

const
  MAX = 20;

type
  TV = array[1..MAX] of byte;


procedure strToVec(linea: string; var VN: TV; var N: byte);
var
  i: byte;
  code: integer;
begin
  N := lenght(linea);
  for i := 1 to N do
      val(linea[i],V[i],code);
end;

procedure LeerNros(var V1,V2: TV; var N,M: byte);
var
  arch: text;
  linea: string
begin
  assign(arch, 'datos.txt');
  resest(arch);
  readln(arch, linea);
  strToVec(linea,V1,N);
  readln(arch, linea);
  strToVec(linea,V2,M);
  close(arch);
end;

procedure Suma(VN1, VN2: TV; N,M: byte; var VN3: TV; var W: byte);

var
  VN1, VN2, VN3: TV;
  N, M, W: byte;

begin
  LeerNros(V1,V2,N,M);
  Suma(VN1,VN2,N,M,VN3,W);
  readln();
end.

