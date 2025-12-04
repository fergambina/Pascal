program ejercicio1;

const
  maxRubros = 10;
  maxDias = 7;

type
  st5 = string[5];
  TVSt5 = array[1..maxRubros] of st5;
  TMReal = array[1..maxRubros, 1..maxDias] of real;
  TRegRubro = record
    codRubro: st5;
    montoFinesSemana: real;
  end;
  TVTRegRubro = array[1..maxRubros] of TRegRubro;

  //CARGA DE DATOS

  procedure leerRubros(var VRubros: TVSt5; var N: byte);
  var
    arch: text;
  begin
    assign(arch, 'rubros.txt');
    reset(arch);
    N := 0;
    while not eof(arch) do
    begin
      N := N + 1;
      readln(arch, VRubros[N]);
    end;
    close(arch);
  end;

  procedure inicializarTMReal(var mat: TMReal; N: byte);
  var
    i, j: byte;
  begin
    for i := 1 to N do
        for j := 1 to maxDias do
            mat[i,j] := 0;
  end;

  function buscarPosCodRubro(VRubros: TVSt5; N: byte; codRubro: st5): byte;
  var
    i: byte;
  begin
    i := 1;
    while (i <= N) and (VRubros[i] <> codRubro) do
          i := i + 1;
    if (i <= N) then
       buscarPosCodRubro := i
    else
      buscarPosCodRubro := 0;
  end;

  procedure leerVentas(var matMontos: TMReal; VRubros: TVSt5; N: byte);
  var
    arch: text;
    monto: real;
    codRubro: st5;
    posCodRubro, dia: byte;
  begin
    assign(arch, 'ventas.txt');
    reset(arch);
    inicializarTMReal(matMontos, N); //Debo inicializarla toda o inicalizarla a medidia que descubro el N y el M?
    while not eof (arch) do
    begin
      read(arch, codRubro);
      posCodRubro := buscarPosCodRubro(VRubros, N, codRubro);
      if posCodRubro <> 0 then
      begin
        readln(arch, dia, monto);
        matMontos[posCodRubro, dia] := matMontos[posCodRubro, dia] + monto;
      end
      else
          readln(arch);
    end;
    close(arch);
  end;

//PUNTO A

function obtenerVentaProm(matMontos: TMReal; i: byte): real;
var
  j: byte;
  acum: real;
begin
  acum := 0;
  for j := 1 to 5 do
      acum := acum + matMontos[i,j];
  obtenerVentaProm := acum / 5;
end;

function posCodRubroMenorVentaProm(matMontos: TMReal; N: byte): byte;
var
  i: byte;
  menorProm, ventaProm: real;
  posCodMenorVentaProm: byte;
begin
  menorProm := 9999;
  posCodMenorVentaProm := 0;
  for i := 1 to N do
  begin
    ventaProm := obtenerVentaProm(matMontos, i);
    if ventaProm < menorProm then
    begin
      menorProm := ventaProm;
      posCodMenorVentaProm := i;
    end
  end;
  posCodRubroMenorVentaProm := posCodMenorVentaProm;
end;


//PUNTO B

function obtenerMontoTotal(matMontos: TMReal; i: byte): real;
var
  j: byte;
  total: real;
begin
  total := 0;
  for j := 1 to maxDias do
      total := total + matMontos[i,j];
  obtenerMontoTotal := total;
end;

function obtenerMontoFinesDeSemana(matMontos: TMReal; i: byte): real;
begin
  obtenerMontoFinesDeSemana := matMontos[i, 6] + matMontos[i, 7];
end;


procedure generarArreglo(var VMontos: TVTRegRubro; var K: byte; matMontos: TMReal; VRubros: TVSt5; N: byte; X: real);
var
  i, j: byte;
  montoTotal: real;
  regCod: TRegRubro;
  posInserta: byte;
begin
  K := 0;
  for i := 1 to N do
  begin
    montoTotal := obtenerMontoTotal(matMontos, i);
    if montoTotal > X then
    begin
      regCod.codRubro := VRubros[i];
      regCod.montoFinesSemana := obtenerMontoFinesDeSemana(matMontos, i);
      posInserta := 1;
      while (posInserta <= K) and (VMontos[posInserta].codRubro < regCod.codRubro) do
            posInserta := posInserta + 1;
      for j := K downto posInserta do
          VMontos[j + 1] := VMontos[j];
      VMontos[posInserta] := regcod;
      K := K + 1;
    end;
  end;
end;

procedure mostrarArreglo(VMontos: TVTRegRubro; K: byte);
var
  i: byte;
begin
  for i := 1 to K do
      writeln('Codigo: ', VMontos[i].codRubro, 'Monto de fines de semana: ', VMontos[i].montoFinesSemana:5:2);
end;

var
  matMontos: TMReal;
  VRubros: TVSt5;
  N, K: byte;
  X: real;
  VMontos: TVTRegRubro;

begin
  leerRubros(VRubros, N);
  leerVentas(matMontos, VRubros, N);
  writeln('==> Codigo de rubro con menor venta promedio en los primeros 5 dias: ', VRubros[posCodRubroMenorVentaProm(matMontos, N)]);
  writeln('Ingrese umbral en miles (X)');
  readln(X);
  generarArreglo(VMontos, K, matMontos, VRubros, N, X);
  mostrarArreglo(VMontos, K);
  readln;
end.

