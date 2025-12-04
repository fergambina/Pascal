{
Una empresa brinda servicios de transporte particular tiene registrados en el archivo 'precios.txt' los precios
de cada zona de la ciudad de acuerdo al horario. El archivo no guarda ningun tipo de orden y en cada linea
tiene los siguientes datos:
   - código de zona (string[4])
   - hora del día (1..24)
   - precio por cuadra (real)
Los codigos de zona pueden repetirse para distintos horarios. Los precios que no estan en el archivo indican
que esa zona y durante esa zona no se brinda serivicio.
Se solicita desarrollar un programa que lea los datos del archivo y almacene la informacion en estructuras
adecuadas para luego:

a)obtener el codigo de la zona con menor precio promedio por cuadra, considerando unicamente aquellos horarios
en los que se brinda serivicio. En caso de que exista mas de uno, informar el primero.

b) Dado un código de zona, una hora del día y una cantidad de kilómetros recorridos, calcular el precio total
del viaje. (1 cuadra = 100mts). informar si la zona no existe o no se puede brindar el servicio para ese viaje

c)Considerando solo aquellas zonas en las que se brinda servicio durante las 24 hs del dia generar y mostrar
un unico arreglo con codigo de zona y hora del dia mas cara. Si una zona posee mas de una hora mas cara, deben
incluirse todas ellas, repitiendo el codigo de zona para cada una. El vector debe quedar ordenado por codigo
de zona. No se permite el uso de algoritmos de ordenamiento.
}


program transporteparticular;

const
  maxHoras = 24;
  maxZonas = 50;
  max = 100;

type
  st4 = string[4];
  TRegPrecio = record
    codZona: st4;
    hora: byte;
  end;
  TMReal = array[1..maxZonas, 1..maxHoras] of real;
  TVSt4 = array[1..maxZonas] of st4;
  TVTRegPrecio = array[1..max] of TRegPrecio;


  function obtenerPosZona(VZonas: TVSt4; N: byte; codZona: st4): byte;
  var
    i: byte;
  begin
    i := 1;
    while (i <= N) and (VZonas[i] <> codZona) do
          i := i + 1;
    if (i <= N) then
       obtenerPosZona := i
    else
      obtenerPosZona := 0;
  end;


  //Carga de datos: Vector de zonas paralelo a la matriz de precios
  procedure cargarDatos(var matPrecios: TMReal; var VZonas: TVSt4; var N: byte);
  var
    arch: text;
    posZona, hora, j: byte;
    codZona: st4;
    precioPorCuadra: real;
  begin
    assign(arch, 'precios.txt');
    reset(arch);
    N := 0;
    while not eof (arch) do
    begin
      readln(arch, codZona, hora, precioPorCuadra);
      posZona := obtenerPosZona(VZonas, N, codZona);
      if posZona = 0 then
      begin
          N := N + 1;
          VZonas[N] := codZona;
          for j := 1 to maxHoras do
              matPrecios[N, j] := 0;
          matPrecios[N, hora] := precioPorCuadra;
      end
      else
          matPrecios[posZona, hora] := precioPorCuadra;
    end;
    close(arch);
  end;


  //Procedimiento que muestra los datos guardados.
  procedure mostrarDatos(matPrecios: TMReal; VZonas: TVSt4; N: byte);
  var
    i, h: byte;
  begin
    writeln('DATOS CARGADOS:');
    writeln('----------------');
    for i := 1 to N do
    begin
      writeln('Zona: ', VZonas[i]);
      for h := 1 to maxHoras do
      begin
        if matPrecios[i, h] <> 0 then
          writeln('  Hora ', h:2, ': $', matPrecios[i, h]:0:2);
      end;
      writeln;
    end;
  end;


  //PUNTO A)

  //obtiene el precio promedio por cuadra
  function obtenerPrecioPromedioPorCuadra(matPrecios: TMReal; i: byte): real;
  var
    j, cont: byte;
    acum: real;
  begin
    acum := 0;
    cont := 0;
    for j := 1 to maxHoras do
    begin
      if matPrecios[i,j] <> 0 then
      begin
        acum := acum + matPrecios[i,j];
        cont := cont + 1;
      end;
    end;
    if cont > 0 then
       obtenerPrecioPromedioPorCuadra := acum / cont
    else
      obtenerPrecioPromedioPorCuadra := 0;
  end;


  //Devuelve la posicion de la zona de menor precio pormedio por cuadra.
  function posZonaMenorPrecioPromedioPorCuadra(matPrecios: TMReal; N: byte): byte;
  var
    i, posMenorPrecioProm: byte;
    menorPrecioProm, precioProm: real;
  begin
    menorPrecioProm := 9999;
    posMenorPrecioProm := 0;
    for i := 1 to N do
    begin
      precioProm := obtenerPrecioPromedioPorCuadra(matPrecios, i);
      if (precioProm <> 0) and (precioProm < menorPrecioProm) then
        begin
          menorPrecioProm := precioProm;            //DEBO MOSTRAR EL PRIMERO  EN CASO DE EQUE EXISTA MASDE UNO
          posMenorPrecioProm := i;
        end
    end;
    posZonaMenorPrecioPromedioPorCuadra := posMenorPrecioProm;
  end;


  //PUNTO B)

  //100m = 0.1km. Cada cuadra tiene 0.1km
  function precioPorViaje(matPrecios: TMReal; posZona, hora: byte; km: real): real;
  var
    cantCuadras: real;
  begin
   cantCuadras := km / 0.1;
   precioPorViaje := cantCuadras * matPrecios[posZona, hora];
  end;



  //PUNTO C


  //Funcion que encuentra el precio mas caro mientras brinde servicio 24hs.
  function obtenerPrecioMasCaro(matPrecios: TMReal; i: byte): real;
  var
    j: byte;
    precioMasCaro: real;
  begin
   j := 1;
   precioMasCaro := 0;
   while (j <= maxHoras) and (matPrecios[i,j] <> 0) do
   begin
         if matPrecios[i,j] > precioMasCaro  then
           precioMasCaro := matPrecios[i,j];
         j := j + 1;
   end;
   if j <= maxHoras then
      obtenerPrecioMasCaro := 0
   else
     obtenerPrecioMasCaro := precioMasCaro;
  end;

  procedure insertaOrdenado(codZona: st4; hora: byte; var VHoraMasCara: TVTRegPrecio; var K: Byte);
  var
    i, pos: byte;
  begin
    pos := 1;
    while(pos <= K) and (VHoraMasCara[pos].codZona < codZona) do
              pos := pos + 1;
    for i := K downto pos do
      VHoraMasCara[i+1] := VHoraMasCara[i];
    VHoraMasCara[pos].codZona := codZona;
    VHoraMasCara[pos].hora := hora;
    K := K + 1;
  end;



  procedure generarVectorHoraDelDiaMasCara(VZonas: TVSt4; matPrecios: TMReal; N: byte; var VHoraMasCara: TVTRegPrecio; var K: byte);
  var
    i, j: byte;
    precioMasCaro: real;
  begin
   K := 0;
   for i := 1 to N do
   begin
     precioMasCaro := obtenerPrecioMasCaro(matPrecios, i);
     if precioMasCaro <> 0 then
     begin
       for j := 1 to maxHoras do
           if precioMasCaro = matPrecios[i,j] then
             insertaOrdenado(VZonas[i], j, VHoraMasCara, K);
     end;
   end; //Fin del for (recorro cada una de las zonas)
  end;

  procedure mostrarVectorHoraMasCara(VHoraMasCara: TVTRegPrecio; K: byte);
  var
    i: byte;
  begin
    writeln;
    writeln('==> Zonas con servicio 24 hs y su(s) hora(s) más cara(s):');
    writeln('---------------------------------------------------------');
    for i := 1 to K do
    begin
      writeln('Zona: ', VHoraMasCara[i].codZona, ' - Hora: ', VHoraMasCara[i].hora);
    end;
  end;

var
  VZonas: TVSt4;
  matPrecios: TMReal;
  codZona: st4;
  N, posZona, hora, K: byte;
  VHoraMasCara: TVTRegPrecio;
  km: real;


begin
  cargarDatos(matPrecios, VZonas, N);
  mostrarDatos(matPrecios, VZonas, N);
  writeln('==> Zona menor precio promedio por cuadra: ', VZonas[posZonaMenorPrecioPromedioPorCuadra(matPrecios, N)]);
  write('Ingrese zona: ');
  readln(codZona);
  posZona := obtenerPosZona(VZonas, N, codZona);
  if posZona <> 0 then
    begin
      write('Ingrese hora: ');
      readln(hora);
      if matPrecios[posZona, hora] <> 0 then
         begin
           write('Ingrese kilometros recorridos: ');
           readln(km);
           write('==> Precio que se debe abonar por ese viaje: $', precioPorViaje(matPrecios, posZona, hora, km):5:2);
         end
      else
          write('No se puede brindar serivicio para ese viaje');
    end
  else
      write('No existe la zona ingresada');
  generarVectorHoraDelDiaMasCara(VZonas, matPrecios, N, VHoraMasCara, K);
  mostrarVectorHoraMasCara(VHoraMasCara, K);
  readln();
end.

