program ejercicio3;

const
  maxElem = 50;
  maxCuadrante = 7;
  nombresCuadrantes: array[1..maxCuadrante] of string = ('Cuadrante I', 'Cuadrante II', 'Cuadrante III', 'Cuadrante IV', 'Centro', 'Eje X' , 'Eje Y');

type
  TRegP = record
    x, y, dist: real;
    cuadrante: byte;
  end;

  TVTRegP = array[1..maxElem] of TRegP;

  TVByte = array[1..maxCuadrante] of byte; //Lo uso para el c)

  function calcularDistanciaAlCentro(P: TRegP): real;
  begin
    calcularDistanciaAlCentro := sqrt(sqr(P.x) + sqr(P.y));
  end;

  function determinarCuadrante(x, y: real): byte;
  begin
    if (x = 0) and (y = 0) then
       determinarCuadrante := 5
    else
      if (y = 0) then
         determinarCuadrante := 6
      else
        if (x = 0) then
           determinarCuadrante := 7
        else
          if x > 0 then
             if y > 0 then
                determinarCuadrante := 1
             else
               determinarCuadrante := 4
          else
               if y > 0 then
                  determinarCuadrante := 2
               else
                 determinarCuadrante := 3;
  end;

  procedure leerConjuntoPuntos(var VPuntos: TVTRegP; var N: byte);
  var
    arch: text;
  begin
    assign(arch, 'datos.txt');
    reset(arch);
    N := 0;
    while not eof(arch) and (N < maxElem) do
    begin
      N := N + 1;
      readln(arch, VPuntos[N].x, VPuntos[N].y);
      VPuntos[N].cuadrante := determinarCuadrante(VPuntos[N].x, VPuntos[N].y);
      VPuntos[N].dist := calcularDistanciaAlCentro(VPuntos[N].x, VPuntos[N].y);
    end;
    close(arch);
  end;



procedure mostrarPuntos(VPuntos: TVTRegP; N: byte);
var
  i: byte;
begin
  writeln('Listado de puntos:');
  writeln('Nro   X       Y       Distancia   Cuadrante');
  writeln('-------------------------------------------');
  for i := 1 to N do
    writeln(i:3, '  ',
            VPuntos[i].x:6:2, '  ',
            VPuntos[i].y:6:2, '     ',
            VPuntos[i].dist:8:2, '        ',
            VPuntos[i].cuadrante);
end;

function obtenerPosMasCercanoAlCentro(VPuntos: TVTRegP; N: byte): byte;
var
  i, posMin: byte;
  minDist: real;
begin
  posMin := 1;
  minDist := VPuntos[posMin].dist;
  for i := 2 to N do
  begin
    if VPuntos[i].dist < minDist then
    begin
      posMin := i;
      minDist := VPuntos[i].dist;
    end;
  end;
  obtenerPosMasCercanoAlCentro := posMin;
end;

function obtenerPosMasLejanoAlCentro(VPuntos: TVTRegP; N: byte): byte;
var
  i, posMax: byte;
  maxDist: real;
begin
  posMax := 1;
  maxDist := VPuntos[posMax].dist;
  for i := 2 to N do
  begin
    if VPuntos[i].dist > maxDist then
    begin
      posMax := i;
      maxDist := VPuntos[i].dist;
    end;
  end;
  obtenerPosMasLejanoAlCentro := posMax;
end;

procedure inicializarTVByte(var vec: TVByte);
var
  i: byte;
begin
  for i := 1 to maxCuadrante do
      vec[i] := 0;
end;

procedure obtenerPorcentajePuntosEnCadaCuadrante(VPuntos: TVTRegP; N: byte);
var
  i: byte;
  VPuntosPorCuadrante: TVByte;
begin
  inicializarTVByte(VPuntosPorCuadrante);
  for i := 1 to N do
    VPuntosPorCuadrante[VPuntos[i].cuadrante] := VPuntosPorCuadrante[VPuntos[i].cuadrante] + 1;
  //Porcentaje de puntos en cada cuadrante
  if N > 0 then
     for i := 1 to maxCuadrante do
       writeln(nombresCuadrantes[i], ': ', (VPuntosPorCuadrante[i] / N) * 100:5:2, '%');
end;

function obtenerDistanciaEntreDosPuntos(P, Q: TRegP): real;
begin
  obtenerDistanciaEntreDosPuntos := sqrt(sqr(Q.x - P.x) + sqr(Q.y - P.y));
end;

var
  VPuntos: TVTRegP;
  N: byte;
  distancia: real;

begin
  leerConjuntoPuntos(VPuntos, N);
  mostrarPuntos(VPuntos, N);
  writeln;
  writeln('(',VPuntos[obtenerPosMasCercanoAlCentro(VPuntos, N)].x:5:2, ',', VPuntos[obtenerPosMasCercanoAlCentro(VPuntos, N)].y:5:2, ')', ' es el punto mas cercano al centro');
  writeln;
  writeln('(',VPuntos[obtenerPosMasLejanoAlCentro(VPuntos, N)].x:5:2, ',', VPuntos[obtenerPosMasLejanoAlCentro(VPuntos, N)].y:5:2, ')', ' es el punto mas lejano al centro');
  writeln;
  obtenerPorcentajePuntosEnCadaCuadrante(VPuntos, N);
  writeln;
  distancia := obtenerDistanciaEntreDosPuntos(VPuntos[1], VPuntos[2]);
  writeln('La distancia entre el punto 1 y el punto 2 es: ', distancia:0:2);
  readln();
end.

