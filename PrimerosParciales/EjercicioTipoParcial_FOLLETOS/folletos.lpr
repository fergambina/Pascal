program folletos;

uses unit1;

const
  maxElem = 20;
  costo = 1.0;

type
  TVByte = array[1..maxElem] of byte;
  TVReal = array[1..maxElem] of real;


function calcularCosto(tipo: char; tam, cantPal: byte): real;
var
  imp: real;
begin
   imp := costo*cantPal;
   case tipo of
   'A': imp := imp*2;
   'B': imp := imp*3;
   'C': imp := imp*5;
   end;
   if tam = 2 then
      calcularCosto := imp*1.5
   else
     calcularCosto := imp;
end;

procedure cargarFolletos(var VCant, VMasL: TVByte; var VCosto: TVReal; var N: byte);
var
  arch: text;
  car, tipo: char;
  tam, i: byte;
begin
  assign(arch, 'folletos.txt');
  reset(arch);
  N := 0;
  while not eof(arch) do
  begin
    N := N + 1;
    VCant[N] := 0;
    VMasL[N] := 0;
    read(arch, tipo, tam, car);
    while car <> '.' do
    begin
      if car = ' ' then
         read(arch, car)
      else
        begin
          VCant[N] := VCant[N] + 1;
          i := 0;
          while (car <> ' ') and (car <> '.') do
          begin
            i := i + 1;
            read(arch, car);
          end;
          if i > VMasL[N] then
             VMasL[N] := i;
        end;
    end;
    VCosto[N] := calcularCosto(tipo, tam, VCant[N]);
    readln(arch);
  end;
  close(arch);
end;

Procedure Escribe(VCosto: TVReal; VMasL, VCant: TVByte; N:byte);
Var
 I:byte;
Begin
Writeln( 'Cantidad PalMasLarga Costo');
For i:= 1 to N do
 Writeln (Vcant[i]:10, VMasL[i]:12, Vcosto[i]:8:2) ;
End;

function maxCosto(VCosto: TVReal; VMasL: TVByte; N: byte): real;
var
 i, posMasLarga, cont: byte;
 suma: real;
begin
     posMasLarga := 1;
     suma := VCosto[posMasLarga];
     cont := 1;
     for i := 2 to N do
     begin
       if VMasL[i] > VMasL[posMasLarga] then
       begin
          posMasLarga := i;
          suma := VCosto[posMasLarga];
          cont := 1;
       end
       else
         if VMasL[i] = VMasL[posMasLarga] then
            begin
              cont := cont + 1;
              suma := suma + VCosto[N];
            end;
     end;
     maxCosto := suma / cont;
end;

function posicionFolletoNPal(VCant: TVByte; N, X: byte): byte;
var
 i: byte;
begin
  i := 1;
  while (i <= N) and (VCant[i] <> X) do
        i := i + 1;
  if (i <= N) then
     posicionFolletoNPal := i
  else
    posicionFolletoNPal := 0;
end;

var
  VCosto: TVReal;
  VCant, VMasL: TVByte;
  N, X, posFolleto: byte;
begin
  cargarFolletos(VCant, VMasL,  VCosto, N);
  escribe(VCosto, VMasL, VCant, N);
  writeln(maxCosto(VCosto, VMasL, N):5:2);
  repeat
    write('Ingrese cantidad de palabras: ');
    readln(X);
  until X > 0;
  posFolleto :=  posicionFolletoNPal(VCant, N, X);
  if posFolleto <> 0 then
     writeln('Costo del folleto que tiene ', X, ' palabras: ', VCosto[posFolleto]:5:2)
  else
    writeln('No existe ese folleto');
  readln();
end.






