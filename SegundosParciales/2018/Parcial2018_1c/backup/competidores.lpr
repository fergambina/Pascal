program competidores;

const
  maxCompetidores = 20;
  maxLanzamientos = 10;

type
  st3 = string[3];
  TVReal = array[1..maxLanzamientos] of real;
  TRegCompetidor = record
    codCompetidor: st3;
    VLanzamientos: TVReal;
    contLanzamientos: byte;
  end;
  TVTRegCompetidor = array[1..maxCompetidores] of TRegCompetidor;
  TVSt3 = array[1..maxCompetidores] of st3;

  function buscarPosCodCompetidor(VCompetidores: TVTRegCompetidor;  N: byte; codCompetidor: st3): byte;
  var
    i: byte;
  begin
    i := 1;
    while (i <= N) and (VCompetidores[i].codCompetidor <> codCompetidor) do
          i := i + 1;
    if (i <= N) then
       buscarPosCodCompetidor := i
    else
      buscarPosCodCompetidor := 0;
  end;

  procedure leerCompetidores(var VCompetidores: TVTRegCompetidor; var N: byte);
  var
    arch: text;
    codCompetidor: st3;
    distancia: real;
    posCodCompetidor: byte;
  begin
    assign(arch, 'competidores.txt');
    reset(arch);
    N := 0;
    while not eof (arch) do
    begin
      readln(arch, codCompetidor, distancia);
      posCodCompetidor := buscarPosCodCompetidor(VCompetidores, N, codCompetidor);
      if posCodCompetidor = 0 then
      begin
        N := N + 1;
        VCompetidores[N].codCompetidor := codCompetidor;
        VCompetidores[N].contLanzamientos := 1;
        VCompetidores[N].VLanzamientos[1] := distancia;
      end
      else
      begin
        VCompetidores[posCodCompetidor].contLanzamientos := VCompetidores[posCodCompetidor].contLanzamientos + 1;
        VCompetidores[posCodCompetidor].VLanzamientos[VCompetidores[posCodCompetidor].contLanzamientos] := distancia;
      end;
    end;
    close(arch);
  end;

  procedure mostrarCompetidores(VCompetidores: TVTRegCompetidor; N: byte);
  var
    i, j: byte;
  begin
    writeln('--- Datos de los Competidores ---');
    for i := 1 to N do
    begin
      write('Competidor ', VCompetidores[i].codCompetidor, ' (', VCompetidores[i].contLanzamientos, ' lanzamientos): ');
      for j := 1 to VCompetidores[i].contLanzamientos do
        write(VCompetidores[i].VLanzamientos[j]:0:2, ' ');
      writeln;
    end;
  end;

  //Punto A

  function obtenerPosCompetidorMayorCantidadLanzamientos(VCompetidores: TVTRegCompetidor; N: byte): byte;
  begin
    if N = 1 then
       obtenerPosCompetidorMayorCantidadLanzamientos := 1
    else
      begin
        if VCompetidores[N].contLanzamientos > VCompetidores[obtenerPosCompetidorMayorCantidadLanzamientos(VCompetidores, N - 1)].contLanzamientos then
           obtenerPosCompetidorMayorCantidadLanzamientos := N
        else
           obtenerPosCompetidorMayorCantidadLanzamientos := obtenerPosCompetidorMayorCantidadLanzamientos(VCompetidores, N - 1);
      end;
  end;

  function promDistanciaCompetidorMayorCantLanzamientos(VCompetidores: TVTRegCompetidor; N: byte): real;
  var
    i, posCompetidorMayorCantidadLanzamientos: byte;
    distanciaTotal : real;
  begin
    distanciaTotal := 0;
    posCompetidorMayorCantidadLanzamientos := obtenerPosCompetidorMayorCantidadLanzamientos(VCompetidores, N);
    for i := 1 to VCompetidores[posCompetidorMayorCantidadLanzamientos].contLanzamientos do
    begin
      distanciaTotal := distanciaTotal + VCompetidores[posCompetidorMayorCantidadLanzamientos].VLanzamientos[i];
    end;
    promDistanciaCompetidorMayorCantLanzamientos := distanciaTotal / VCompetidores[posCompetidorMayorCantidadLanzamientos].contLanzamientos;
  end;

  //Punto b

  function menorMarcaPrimerLanzamiento(VCompetidores: TVTRegCompetidor; N: byte): real;
  var
    i: byte;
    menorMarca: real;
  begin
    menorMarca := VCompetidores[1].VLanzamientos[1];
    for i := 2 to N do
    begin
      if VCompetidores[i].VLanzamientos[1] < menorMarca then
         menorMarca :=  VCompetidores[i].VLanzamientos[1];
    end;
    menorMarcaPrimerLanzamiento := menorMarca;
  end;

//Punto C

function superaX(VCompetidores: TVTRegCompetidor; i: byte; X: real): boolean;
var
  j : byte;
begin
  j := 1;
  while (j <= VCompetidores[i].contLanzamientos) and (VCompetidores[i].VLanzamientos[j] < X) do
        j := j + 1;
  if (j <= VCompetidores[i].contLanzamientos) then
     superaX := true
  else
    superaX := false;
end;

procedure generarArregloSuperanX(var vec: TVSt3; var K: byte; VCompetidores: TVTRegCompetidor; N: byte; X: real);
var
  i: byte;
begin
  K := 0;
  for i := 1 to N do
  begin
    if superaX(VCompetidores, i, X) then
     begin
       K := K + 1;
       vec[K] := VCompetidores[i].codCompetidor;
     end;
  end;
end;

procedure mostrarArreglo(vec: TVSt3;  K: byte);
begin
  write(vec[K], ' ');
  if K > 1 then
   mostrarArreglo(vec, K - 1);
end;

var
  VCompetidores: TVTRegCompetidor;
  N, K: byte;
  vec: TVSt3;
  X: real;

begin
  leerCompetidores(VCompetidores, N);
  mostrarCompetidores(VCompetidores, N);
  writeln('==> Promedio de distancia del competidor con mayor cantidad de lanzamientos: ', promDistanciaCompetidorMayorCantLanzamientos(VCompetidores, N):5:2);
  writeln('==> Menor marca en el primer lanzamiento: ', menorMarcaPrimerLanzamiento(VCompetidores, N):5:2);
  repeat
    write('Ingrese distancia umbral minima: ');
    readln(X);
  until (x >= 0);
  generarArregloSuperanX(vec, K, VCompetidores, N, X);
  mostrarArreglo(vec, K);
  readln;
end.

