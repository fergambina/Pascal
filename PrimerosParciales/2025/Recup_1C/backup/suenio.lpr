program suenio;
type
  MAXDIAS = 7;

type
  st10 = string[10];
  TVByte = array[1..MAXDIAS] of byte;
  TVReal = array[1..MAXDIAS] of real;

  procedure convertirANumero(dia: st10; var ndia: byte);
  begin
    case dia of
    'Lunes' : ndia := 1;
    'Martes': ndia := 2;
    'Miercoles' : ndia := 3;
    'Jueves': ndia := 4;
    'Viernes': ndia := 5;
    'Sabado' : ndia := 6;
    'Domingo' : ndia := 7;
  end;

  procedure inicializarTVByte(var vec: TVByte);
  var
    i: byte;
  begin
    for i := 1 to N do
        vec[i] := 0
  end;

  procedure inicializarTVReal(var vec: TVReal);
  var
    i: byte;
  begin
    for i := 1 to N do
        vec[i] := 0
  end;

procedure cargarDatos(var VHorasL, VHorasP: TVReal; var VCantDias: TVByte; mes: byte; anio: word);
var
  arch: text;
  horasP, horasL: real;
  dia, fecha: st10;
  aux: char;
  ndia: byte
begin
  assign(arch, 'datos.txt');
  reset(arch);
  inicializarTVByte(VCantHoras);
  incializarTVReal(VHorasL);
  incializarTVReal(VHorasP);
  while not eof (arch) do
  begin
    read(arch, dia, aux, fecha);
    if copy(fecha,4,5) = mes and copy(fecha,7,10) then
    begin
      readln(arch, horasP, horasL)l
      convertirANumero(dia, ndia);
      VCantDias[ndia] := VCantDias[ndia] + 1;
      VHorasL[ndia] := VHorasl[ndia] + horasL;
      VHorasP[ndia] := VHorasP[ndia] + horasP;
    end
    else
        readln(arch);
  end;
  close(arch);
end;

begin

end.

