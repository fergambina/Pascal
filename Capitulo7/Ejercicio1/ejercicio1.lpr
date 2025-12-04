program ejercicio1;

const
  maxElem = 20;
  maxEstacion = 4;

type
  st20 = string[20];
  TRegFecha = record
    dia, mes: byte;
    anio: word;
  end;

  TRegP = record
    nombre: st20;
    fecha: TRegFecha;
  end;

  TVTRegP = array[1..maxElem] of TRegP;

  TVByte = array[1..maxEstacion] of byte;


  procedure leerDatos(var VPersonas: TVTRegP; var N: byte);
  var
    res: char;
  begin
    N := 0;
    repeat
      write('Ingrese datos (S/N): ');
      readln(res);
      res := upcase(res);
    until (res = 'S') or (res = 'N');
    while (res = 'S') and (N < maxElem) do
    begin
      N := N + 1;
      with VPersonas[N] do
      begin
        write('Ingrese nombre: ');
        readln(nombre);
        writeln('=== Fecha de nacimiento ===');
        repeat
          write('Ingrese dia: ');
          readln(fecha.dia);
        until (fecha.dia > 0) and (fecha. dia <= 31);
        repeat
          write('Ingrese mes: ');
          readln(fecha.mes);
        until (fecha.mes > 0) and (fecha.mes <= 12);
        repeat
          write('Ingrese anio: ');
          readln(fecha.anio);
        until (fecha.anio >= 1925) and (fecha.anio <= 2008);
      end;
      repeat
        write('Ingrese datos (S/N): ');
        readln(res);
        res := upcase(res);
      until (res = 'S') or (res = 'N');
    end;
  end;

  procedure mostrarDatos(VPersonas: TVTRegP; N: byte);
  var
    i: byte;
  begin
    for i := 1 to N do
        writeln('Nombre: ', VPersonas[i].nombre, ' Fecha de nacimiento: ', VPersonas[i].fecha.dia, '/', VPersonas[i].fecha.mes, '/', VPersonas[i].fecha.anio);
    writeln;
  end;

  function obtenerPosMaximoDelVector(VCantCumpleaniosPorEstacion: TVByte): byte;
  var
    i, max, posMax: byte;
  begin
    posMax := 1;
    max := VCantCumpleaniosPorEstacion[posMax];
    for i := 2 to maxEstacion do
    begin
      if VCantCumpleaniosPorEstacion[i] > max then
      begin
         max := VCantCumpleaniosPorEstacion[i];
         posMax := i;
      end;
    end;
    obtenerPosMaximoDelVector := posMax;
  end;

  procedure inicializarTVByte(var VCantCumpleaniosPorEstacion: TVByte);
  var
    i: byte;
  begin
    for i := 1 to maxEstacion do
        VCantCumpleaniosPorEstacion[i] := 0;
  end;

  procedure informarEstacionMasCumpleanios(VPersonas: TVTRegP; N: byte);
  var
    i, posMax, pos: byte;
    VCantCumpleaniosPorEstacion: TVByte;
  begin
    inicializarTVByte(VCantCumpleaniosPorEstacion);
    for i := 1 to N do
    begin
      case VPersonas[i]. fecha.mes of
      1,2:
        begin
          pos := 1;
          VCantCumpleaniosPorEstacion[pos] := VCantCumpleaniosPorEstacion[pos] + 1;
        end;
      4,5:
        begin
          pos :=2;
          VCantCumpleaniosPorEstacion[pos] := VCantCumpleaniosPorEstacion[pos] + 1;
        end;
      7,8:
        begin
          pos :=3;
          VCantCumpleaniosPorEstacion[pos] := VCantCumpleaniosPorEstacion[pos] + 1;
        end;
      10,11:
        begin
          pos :=4;
          VCantCumpleaniosPorEstacion[pos] := VCantCumpleaniosPorEstacion[pos] + 1;
        end;
      3:
        begin
          if (VPersonas[i].fecha.dia >= 21) then
          begin
            pos := 2;
            VCantCumpleaniosPorEstacion[pos] := VCantCumpleaniosPorEstacion[pos] + 1
          end
          else
          begin
            pos := 1;
            VCantCumpleaniosPorEstacion[pos] := VCantCumpleaniosPorEstacion[pos] + 1
          end;
        end;
      6:
        begin
          if (VPersonas[i].fecha.dia >= 21) then
          begin
            pos := 3;
            VCantCumpleaniosPorEstacion[pos] := VCantCumpleaniosPorEstacion[pos] + 1
          end
          else
          begin
            pos := 2;
            VCantCumpleaniosPorEstacion[pos] := VCantCumpleaniosPorEstacion[pos] + 1
          end;
        end;
      9:
        begin
          if (VPersonas[i].fecha.dia >= 21) then
          begin
            pos := 4;
            VCantCumpleaniosPorEstacion[pos] := VCantCumpleaniosPorEstacion[pos] + 1
          end
          else
          begin
            pos := 3;
            VCantCumpleaniosPorEstacion[pos] := VCantCumpleaniosPorEstacion[pos] + 1
          end;
        end;
      12:
        begin
          if (VPersonas[i].fecha.dia >= 21) then
          begin
            pos := 1;
            VCantCumpleaniosPorEstacion[pos] := VCantCumpleaniosPorEstacion[pos] + 1
          end
          else
          begin
            pos := 4;
            VCantCumpleaniosPorEstacion[pos] := VCantCumpleaniosPorEstacion[pos] + 1
          end;
        end;
      end; //Fin del case
    end; //Fin del for
    posMax := obtenerPosMaximoDelVector(VCantCumpleaniosPorEstacion);
    case posMax of
    1: writeln('El verano es la estacion con mas cumpleanios');
    2: writeln('El otonio es la estacion con mas cumpleanios');
    3: writeln('El invierno es la estacion con mas cumpleanios');
    4: writeln('La primevera es la estacion con mas cumpleanios');
    end;
  end;

  var
    VPersonas: TVTRegP;
    N: byte;

begin
  leerDatos(VPersonas, N);
  writeln;
  mostrarDatos(VPersonas, N);
  writeln;
  informarEstacionMasCumpleanios(VPersonas, N);
  readln();

end.

