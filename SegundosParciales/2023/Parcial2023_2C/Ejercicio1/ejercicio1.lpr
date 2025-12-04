program ejercicio1;

const
  maxCereales = 50;
  maxSilos = 10;
  minImporte = 100000000;

 type
   st10 = string[10];
   TRegCereal = record
     tipoCereal: st10;
     precioPorTon: real;
   end;
   TVTRegCereal = array[1..maxCereales] of TRegCereal;
   TMReal = array[1..maxCereales, 1..maxSilos] of real;
   TRegSilo = record
     codSilo: byte;
     importeTotal: real;
   end;
   TVTRegSilo = array[1..maxSilos] of TRegSilo;

   procedure leerCereales(var VCereales: TVTRegCereal; var N: byte);
   var
     arch: text;
   begin
     assign(arch, 'cereales.txt');
     reset(arch);
     N := 0;
     while not eof(arch) do
     begin
       N := N + 1;             //Debo usar la funcion trim para quitar espacios sobrantes? punto A.
       readln(arch, VCereales[N].tipoCereal, VCereales[N].precioPorTon);
     end;
     close(arch);
   end;

   procedure inicializarTMReal(var mat: TMReal; N: byte);
   var
     i, j: byte;
   begin
     for i := 1 to N do
         for j := 1 to maxSilos do
             mat[i,j] := 0;
   end;

   function buscarPosTipoCereal(VCereales: TVTRegCereal; N: byte; tipoCereal: st10): byte;
   var
     i: byte;
   begin
     i := 1;
     while (i <= N) and (VCereales[i].tipoCereal <> tipoCereal) do
           i := i + 1;
     if (i <= N) then
        buscarPosTipoCereal := i
     else
       buscarPosTipoCereal := 0;
   end;

   procedure leerExportaciones(var matToneladas: TMReal; VCereales: TVTRegCereal; N: byte);
   var
     arch: text;
     posTipoCereal, silo: byte;            //M = maxSilos.
     tipoCereal: st10;
     aux: char;
     toneladas: real;
   begin
     assign(arch, 'exportaciones.txt');
     reset(arch);
     inicializarTMReal(matToneladas, N);
     while not eof(arch) do
     begin
       readln(arch, silo, aux, tipoCereal, toneladas);
       posTipoCereal := buscarPosTipoCereal(VCereales, N, tipoCereal);
       if posTipoCereal <> 0 then
         matToneladas[posTipoCereal, silo] := matToneladas[posTipoCereal, silo] + toneladas
     end;
     close(arch);
   end;

   procedure mostrarCereales(VCereales: TVTRegCereal; N: byte);
  var
    i: byte;
  begin
    writeln('Listado de cereales:');
    writeln('---------------------');
    for i := 1 to N do
      writeln(i, '. ', VCereales[i].tipoCereal, ' - Precio por ton: ', VCereales[i].precioPorTon:0:2);
  end;

  procedure mostrarExportaciones(matToneladas: TMReal; VCereales: TVTRegCereal; N: byte);
  var
    i, j: byte;
  begin
    writeln;
    writeln('Exportaciones por cereal y silo:');
    writeln('---------------------------------');
    for i := 1 to N do
    begin
      writeln('Cereal: ', VCereales[i].tipoCereal);
      for j := 1 to maxSilos do
        if matToneladas[i, j] > 0 then
          writeln('  Silo ', j, ': ', matToneladas[i, j]:0:2, ' toneladas');
      writeln;
    end;
  end;

  //PUNTO A

  procedure cantSilosDondeSeGuardo(matToneladas: TMReal; VCereales: TVTRegCereal; N, posTipoCereal: byte);
  var
    j, cantSilos: byte;
  begin
    cantSilos := 0;
    for j := 1 to maxSilos do
    begin
      if matToneladas[posTipoCereal, j] > 0 then
        cantSilos := cantSilos + 1;
    end;
    if cantSilos > 0 then
      writeln('El cereal ', VCereales[posTipoCereal].tipoCereal, ' se  guardo en ', cantSilos, ' silos')
    else
      writeln('El cereal ', VCereales[posTipoCereal].tipoCereal, ' no se guardo en ningun silo');
  end;

  function calcularImporte(matToneladas: TMReal; VCereales: TVTRegCereal; N, j: byte): real;
  var
    importe: real;
    i: byte;
  begin
    importe := 0;
    for i := 1 to N do
      importe := importe + matToneladas[i,j] * VCereales[i].precioPorTon;
    importe := importe * 360;
    if importe > minImporte then
      importe := importe + (importe * 25) / 100
    else
      importe := importe - (importe * 5) / 100;
    calcularImporte := importe;
  end;

  procedure generarArreglo(matToneladas: TMReal; VCereales: TVTRegCereal; N: byte; toneladas: real; var VSilos: TVTRegSilo; var K: byte);
  var
    j, i: byte;
    totalToneladas: real;
    importe: real;
  begin
    K := 0;
    for j := 1 to maxSilos do
    begin
      totalToneladas := 0;
      for i := 1 to N do
          totalToneladas := totalToneladas + matToneladas[i,j];
      if totalToneladas > toneladas then
      begin
        importe := calcularImporte(matToneladas, VCereales,  N, j);
        K := K + 1;
        VSilos[K].codSilo := j;
        VSilos[K].importeTotal := importe
      end;
    end;
  end;

  procedure mostrarVectorSilos(VSilos: TVTRegSilo; K: byte);
  var
    i: byte;
  begin
    for i := 1 to K do
    begin
      writeln('Silo: ', VSilos[i].codSilo, ' Importe: ', VSilos[i].importeTotal:5:2);
    end;
    writeln;
  end;

var
  matToneladas: TMReal;
  VSilos: TVTRegSilo;
  N, posTipoCereal, K: byte;
  VCereales: TVTRegCereal;
  tipoCereal: st10;
  toneladas: real;

begin
  leerCereales(VCereales, N);
  leerExportaciones(matToneladas, VCereales, N);
  mostrarCereales(VCereales, N);
  mostrarExportaciones(matToneladas, VCereales, N);
  write('Ingrese tipo de cereal: ');
  readln(tipoCereal);
  posTipoCereal := buscarPosTipoCereal(VCereales, N, tipoCereal);
  if posTipoCereal = 0 then
     writeln('El cereal ingresado no existe')
  else
     cantSilosDondeSeGuardo(matToneladas, VCereales, N, posTipoCereal);
  writeln;
  repeat
    write('Ingrese toneladas: ');
    readln(toneladas);
  until toneladas > 0;
  writeln;
  generarArreglo(matToneladas, VCereales, N, toneladas, VSilos, K);
  mostrarVectorSilos(VSilos, K);
  readln();
end.

