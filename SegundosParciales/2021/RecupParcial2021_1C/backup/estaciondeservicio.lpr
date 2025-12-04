program estaciondeservicio;

const
  maxCombustibles = 10;
  maxSurtidores = 10;
  max = 20;

type
  st10 = string[10];
  st4 = string[4];
  TMReal = array[1..maxSurtidores, 1..maxCombustibles] of real;
  TRegCombustible = record
    tipoCombustible: st10;
    precioLitro: real;
  end;
  TVTRegCombustible = array[1..maxCombustibles] of TRegCombustible;
  TVSt4 = array[1..maxSurtidores] of st4;
  TRegPuntoC = record
    codSurtidor: st4;
    tipoCombustible: st10;
  end;
  TVTRegPuntoC = array[1..max] of TRegPuntoC;

procedure leerCombustibles(var VCombustibles: TVTRegCombustible; var M: byte);
var
  arch: text;
  i: byte;
begin
  assign(arch, 'combustibles.txt');
  reset(arch);
  readln(arch, M);
  for i := 1 to M do
    readln(arch, VCombustibles[i].tipoCombustible, VCombustibles[i].precioLitro);
  close(arch);
end;

procedure leerVentas(var matCantidadLitros: TMReal; var VSurtidores: TVSt4; var N: byte; M: byte);
var
  arch: text;
  j: byte;
begin
  assign(arch, 'ventas.txt');
  reset(arch);
  N := 0;
  while not eof(arch) do
  begin
    N := N + 1;
    read(arch, VSurtidores[N]);
    for j := 1 to M do
        read(arch, matCantidadLitros[N, j]);
    readln(arch);
  end;
  close(arch);
end;

procedure mostrarDatos(VCombustibles: TVTRegCombustible; matCantidadLitros: TMReal; VSurtidores: TVSt4; N, M: byte);
var
  i, j: byte;
begin
  writeln('=== MATRIZ DE VENTAS DE COMBUSTIBLES POR SURTIDOR ===');

  // Encabezado: tipos de combustible como columnas
  write('Surtidor':12);
  for j := 1 to M do
    write(VCombustibles[j].tipoCombustible:12);
  writeln;

  // Filas: surtidores con los litros vendidos de cada combustible
  for i := 1 to N do
  begin
    write(VSurtidores[i]:12);
    for j := 1 to M do
      write(matCantidadLitros[i, j]:12:2);
    writeln;
  end;
end;



//Punto A

function buscarPosCodSurtidor(VSurtidores: TVSt4; N: byte; S: st4): byte;
var
  i: byte;
begin
  i := 1;
  while (i <= N) and (VSurtidores[i] <> S) do
        i := i + 1;
  if (i <= N) then
      buscarPosCodSurtidor := i
  else
    buscarPosCodSurtidor := 0;
end;

function obtenerPosCombustibleQueMasSeVendio(matCantidadLitros: TMReal; i, M: byte): byte;
begin
  if M = 1 then
    obtenerPosCombustibleQueMasSeVendio := M
  else
    if matCantidadLitros[i,M] > matCantidadLitros[i, obtenerPosCombustibleQueMasSeVendio(matCantidadLitros, i, M - 1)] then
       obtenerPosCombustibleQueMasSeVendio := M
    else
      obtenerPosCombustibleQueMasSeVendio := obtenerPosCombustibleQueMasSeVendio(matCantidadLitros, i, M - 1);
end;

//Punto b

function obtenerTotalVentas(matCantidadLitros: TMReal; VCombustibles: TVTRegCombustible; N, M: byte): real;
var
  tot: real;
  i, j: byte;
begin
  tot := 0;
  for j := 1 to M do
      for i := 1 to N do
          tot := tot + matCantidadLitros[i,j]*VCombustibles[j].precioLitro;
  obtenerTotalVentas := tot;
end;

function obtenerTotalVentasTipoCombustible(matCantidadLitros: TMReal; VCombustibles: TVTRegCombustible; N, j: byte): real;
begin
  if N = 0 then
     obtenerTotalVentasTipoCombustible := 0
  else
    obtenerTotalVentasTipoCombustible := matCantidadLitros[N, j]*VCombustibles[j].precioLitro + obtenerTotalVentasTipoCombustible(matCantidadLitros, VCombustibles, N - 1, j);
end;

procedure porcDeVentaPorCombustible(matCantidadLitros: TMReal; VCombustibles: TVTRegCombustible; N, M: byte);
var
  totalVentas, totalVentasTipoCombustible: real;
  j: byte;
begin
  totalVentas := obtenerTotalVentas(matCantidadLitros, VCombustibles, N, M);
  for j := 1 to M do
  begin
    totalVentasTipoCombustible := obtenerTotalVentasTipoCombustible(matCantidadLitros, VCombustibles, N, j);
    writeln(VCombustibles[j].tipoCombustible, ' = ', ((totalVentasTipoCombustible/totalVentas)*100):5:2);
  end;
end;

//Punto C

procedure generarArreglo(var vec: TVTRegPuntoC; var K: byte; VCombustibles: TVTRegCombustible; VSurtidores: TVSt4; matCantidadLitros: TMReal; N, M: byte; X: real);
var
  i, j: byte;
begin
  K := 0;
  for i := 1 to N do
  begin
    for j := 1 to M do
    begin
      if matCantidadLitros[i,j] > X then
         begin
           K := K + 1;
           vec[K].codSurtidor := VSurtidores[i];
           vec[K].tipoCombustible := VCombustibles[j].tipoCombustible;
         end;
    end;
  end;
end;

procedure mostrarArreglo(vec: TVTRegPuntoC; K: byte);
var
  i: byte;
begin
  for i := 1 to K do
      writeln(vec[K].codSurtidor, ',', vec[K].tipoCombustible);
  writeln;
end;

var
  VCombustibles: TVTRegCombustible;
  N, M, posCodSurtidor, K: byte;
  matCantidadLitros: TMReal;
  VSurtidores: TVSt4;
  S: st4;
  X: real;
  vec: TVTRegPuntoC;


begin
  leerCombustibles(VCombustibles, M);
  leerVentas(matCantidadLitros, VSurtidores, N, M);
  mostrarDatos(VCombustibles, matCantidadLitros, VSurtidores, N, M);
  write('Ingrese surtidor: ');
  readln(S);
  posCodSurtidor := buscarPosCodSurtidor(VSurtidores, M, S);
  if posCodSurtidor = 0 then
      writeln('No existe el surtidor ingresado')
  else
    writeln('Para el surtidor ', VSurtidores[posCodSurtidor], ' el tipo de combustible que mas se vendio es: ', VCombustibles[obtenerPosCombustibleQueMasSeVendio(matCantidadLitros, posCodSurtidor, M)].tipoCombustible);
  porcDeVentaPorCombustible(matCantidadLitros, VCombustibles, N, M);
  repeat
  write('Ingrese umbral minimo de litros de combustible: ');
  readln(X);
  until (X > 0);
  generarArreglo(vec, K, VCombustibles, VSurtidores, matCantidadLitros, N, M, X);
  mostrarArreglo(vec, K);
  readln;
end.

