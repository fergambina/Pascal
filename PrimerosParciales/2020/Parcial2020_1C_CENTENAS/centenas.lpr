program centenas;

const
  maxElem = 9;

type
  TVByte = array[0..maxElem] of byte;

procedure InicializarVec(var V: TVByte);
var
  i: byte;
begin
  for i := 0 to maxElem do
  begin
    v[i] := 0;
  end;
end;

procedure cargarVectores(var VCantidad, VMayor: TVByte; var N: byte);
var
  arch: text;
  num: word;
begin
  inicializarVec(VCantidad);
  inicializarVec(VMayor);
  assign(arch, 'datos.txt');
  reset(arch);
  N := 0;
  while not eof(arch) do
  begin
    readln(arch, num);
    if (num >= 1) and (num <= 99) then
    begin
      N := num div 10;
      VCantidad[N] := VCantidad[N] + 1;
      if num > VMayor[N] then
         VMayor[N] := num;
    end;
  end;
  close(arch);
end;

procedure MostrarResultados(VCantidad, VMayor: TVByte; N: byte);
var
  i: byte;
begin
  WriteLn('Decena  Cantidad  Maximo');
  for i := 0 to 9 do
    WriteLn('  ', i:2, '       ', VCantidad[i]:2, '       ', VMayor[i]:2);
end;

function todasLasDecenasCubiertas(VCantidad: TVByte; N: byte): boolean;
var
  i: byte;
  cubiertas: boolean;
begin
  cubiertas := true;
  i := 0;
  while (i <= N) and (VCantidad[i] <> 0 ) do
        i := i + 1;
  if (i <= N) then
     cubiertas := false;
  todasLasDecenasCubiertas := cubiertas;
end;

var
  VCantidad, VMayor: TVByte;
  N: byte;

begin
  cargarVectores(VCantidad, VMayor, N);
  mostrarResultados(VCantidad, VMayor, N);
  if todasLasDecenasCubiertas(VCantidad, N) then
     writeln('Todas las decenas estan cubiertas')
  else
      writeln('No todas las decenas estan cubiertas');
  readln();
end.

