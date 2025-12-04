{Una aerolinea tiene registrados distintos aeropuertos en el mundo en un archivo 'aeropuertos.txt' que en cada
linea posee un codigo de aeropuerto (st3) y el costo de uso por la pista.

Por otro lado se cuenta con un archivo 'vuelos.txt' que contiene las rutas que ofrece. El archivo no guarda
ningun tipo de orden y en cada linea tiene los siguientes datos:
- codigo de aeropuerto origen
- codigo de aeropuerto destino
- distancia que recorre en millas

No todas las combinaciones de origen y destino estan en el archivo, ya que puede haber rutas que las
aerolineas no ofrezca. Dos aeropuertos pueden tener distintas distancias a la ida y a la vuelta, debido a
diferencias en los recorridos.

a) Generar y mostrar un unico arreglo con codigo de aeropuerto y distancia promedio por ruta (incluyendo tanto
vuelos de ida como de vuelta), para aquellos aeropuertos que tengan un costo por uso de pista menor menor a
X (dato ingresado por teclado).

b) Dado dos codigos de aeropuertos (origen y destino) y un costo de viaje por milla C, identificar
si existe alguna escala que permita mejorar el precio final respecto del vuelo directo (sin escalas). El precio
de un vuelo se calcula como: C X D + P, sindo D la distancia total que recorre y P la suma de los costos por
uso de la pista de cada aeropuerto (origen, destino y/o escala). Si existe, informar el codigo del aeropuerto
de la escala y el costo final. Caso contrario, informar el precio del vuelo directo.}

program ejercicio1;

const
  maxAeropuertos = 20;

type
  st3 = string[3];
  TRegAeropuerto = record
    codAeropuerto: st3;
    costoPorUsoPista: real;
    distanciaProm: real;   //Debo usar otro regirstro PARA CARGAR VDistProm?
  end;
  TMReal = array[1..maxAeropuertos, 1..maxAeropuertos] of real;
  TVTRegAeropuerto = array[1..maxAeropuertos] of TRegAeropuerto;

  //CARGA DE DATOS

  procedure inicializarTMReal(var mat: TMReal; N: byte);
  var
    i, j: byte;                 //Debo inicializar toda la matriz? o solo los elementos q se usan?
  begin                         //No se utilizan  los elementos de la diagonal principal.
    for i := 1 to N do
        for j := 1 to N do
            mat[i,j] := 0;
  end;

  procedure cargarCostoAeropuertos(var VCostos: TVTRegAeropuerto; var N: byte);
  var
    arch: text;
  begin
    assign(arch, 'aeropuertos.txt');
    reset(arch);
    N := 0;
    while not eof(arch) do
    begin
      N := N + 1;
      readln(arch, VCostos[N].codAeropuerto, VCostos[N].costoPorUsoPista);
    end;
    close(arch);
  end;

  function buscarPosCod(VCostos: TVTRegAeropuerto; N: byte; codAeropuerto: st3): byte;
  var
    i: byte;
  begin
    i := 1;
    while (i <= N) and (VCostos[i].codAeropuerto <> codAeropuerto) do
          i := i + 1;
    if (i <= N) then
       buscarPosCod := i
    else
      buscarPosCod := 0;
  end;

  procedure cargarRutas(VCostos: TVTRegAeropuerto; N: byte; var matDistancias: TMReal);
  var
    arch: text;
    codAeropuertoO, codAeropuertoD: st3;
    distancia: real;
    aux: char;
    posCodAeropuertoO, posCodAeropuertoD: byte;
  begin
    assign(arch, 'vuelos.txt');
    reset(arch);
    inicializarTMReal(matDistancias, N);
    while not eof(arch) do
    begin
      readln(arch, codAeropuertoO, aux, codAeropuertoD, distancia);
      posCodAeropuertoO := buscarPosCod(VCostos, N, codAeropuertoO);
      posCodAeropuertoD := buscarPosCod(VCostos, N, codAeropuertoD);
      matDistancias[posCodAeropuertoO, posCodAeropuertoD] := distancia;
    end;
    close(arch);
  end;

  //MUESTRA CARGA DE DATOS

  procedure mostrarDatos(VCostos: TVTRegAeropuerto; matDistancias: TMReal; N: byte);
  var
    i, j: byte;
  begin
    writeln('=== COSTOS DE USO DE PISTA POR AEROPUERTO ===');
    for i := 1 to N do
      writeln('Codigo: ', VCostos[i].codAeropuerto, ' - Costo por uso: $', VCostos[i].costoPorUsoPista:0:2);

    writeln;
    writeln('=== MATRIZ DE DISTANCIAS ENTRE AEROPUERTOS ===');

    // Imprimir cabecera (códigos destino)
    write('       ');
    for j := 1 to N do
      write(VCostos[j].codAeropuerto:8);
    writeln;

    // Imprimir filas con código origen y distancias
    for i := 1 to N do
    begin
      write(VCostos[i].codAeropuerto:7);
      for j := 1 to N do
        write(matDistancias[i, j]:8:2);
      writeln;
    end;
  end;

  //PUNTO A


  function distanciaProm(matDistancias: TMReal; i, N: byte): real;
  var
    distTotal: real;
    contRutas, j: byte;
  begin
    contRutas := 0;
    distTotal := 0;
    for j := 1 to N do
    begin
      if matDistancias[i,j] <> 0 then
      begin
        contRutas := contRutas + 1;
        distTotal := distTotal + matDistancias[i,j];
      end;
      if matDistancias[j,i] <> 0 then
      begin
        contRutas := contRutas + 1;
        distTotal := distTotal + matDistancias[j,i];
      end;
    end;
    if contRutas > 0 then
       distanciaProm := distTotal / contRutas
    else
      distanciaProm := 0;
  end;

  procedure generarArreglo(VCostos: TVTRegAeropuerto; matDistancias: TMReal; N: byte; X: real; var VDistProm: TVTRegAeropuerto; var K: byte);
  var
    i: byte;
    distProm: real;
  begin
    K := 0;
    for i := 1 to N do
    begin
      if VCostos[i].costoPorUsoPista < X then
      begin
        distProm := distanciaProm(matDistancias, i, N);
        K := K + 1;
        VDistProm[K].codAeropuerto := VCostos[i].codAeropuerto;
        VDistProm[K].distanciaProm := distProm;
      end;
    end; //Fin del for
  end;

  procedure mostrarDistanciasPromedio(VDistProm: TVTRegAeropuerto; K: byte);
  var
    i: byte;
  begin
    writeln('=== AEROPUERTOS CON COSTO MENOR AL UMBRAL Y SU DISTANCIA PROMEDIO ===');
    for i := 1 to K do
      writeln('Codigo: ', VDistProm[i].codAeropuerto, ' - Distancia promedio: ', VDistProm[i].distanciaProm:0:2, ' km');
  end;


  //PUNTO B
  procedure buscarMejorEscala(VCostos: TVTRegAeropuerto; matDistancias: TMReal; N: byte; posCodAeropuertoO, posCodAeropuertoD: byte; C: real);
  var
    precioSinEscala, precioEscala, mejorPrecio, dist1, dist2: real;
    existeMejor: boolean;
    mejorEscala: st3;
    i: byte;
  begin
    precioSinEscala := C * matDistancias[posCodAeropuertoO, posCodAeropuertoD] + VCostos[posCodAeropuertoD].costoPorUsoPista + VCostos[posCodAeropuertoO].costoPorUsoPista;
    mejorPrecio := precioSinEscala;
    existeMejor := false;
    for i := 1 to N do
    begin
      if (i <> posCodAeropuertoO) and (i <> posCodAeropuertoD) then
      begin
        dist1 := matDistancias[posCodAeropuertoO,i];
        dist2 := matDistancias[i, posCodAeropuertoD];
        if (dist1 > 0) and (dist2 > 0) then
        begin
          precioEscala := C * (dist1 + dist2) + VCostos[posCodAeropuertoO].costoPorUsoPista + VCostos[i].costoPorUsoPista + VCostos[posCodAeropuertoD].costoPorUsoPista;
          if precioEscala < mejorPrecio then
          begin
            mejorPrecio := precioEscala;
            mejorEscala := VCostos[i].codAeropuerto;
            existeMejor := true;
          end;
        end;
      end;
    end; //Fin del for
    if existeMejor then
    begin
      writeln('Existe una escala mas economica ', mejorEscala);
      writeln('Precio con escala: $', precioEscala:5:2);
    end
    else
    begin
      writeln('No existe escala mas economica.');
      writeln('Precio del vuelo directo: $', precioSinEscala:0:2);
    end;
  end;

var
  VCostos, VDistProm: TVTRegAeropuerto;
  matDistancias: TMReal;
  N, K: byte;
  X, C: real;
  codAeropuertoD, codAeropuertoO: st3;
  posCodAeropuertoD, posCodAeropuertoO: byte;

begin
  cargarCostoAeropuertos(VCostos, N);
  cargarRutas(VCostos, N, matDistancias);
  mostrarDatos(VCostos, matDistancias, N);
  writeln;
  repeat
    write('Ingrese umbral de costo por uso de pista: ');
    readln(X);
  until (X >= 1);
  generarArreglo(VCostos, matDistancias, N, X, VDistProm, K);
  writeln;
  mostrarDistanciasPromedio(VDistProm, K);
  writeln;
  write('Ingrese codigo del aeropuerto origen: ');
  readln(codAeropuertoO);
  posCodAeropuertoO := buscarPosCod(VCostos, N, codAeropuertoO);
  if posCodAeropuertoO <> 0 then
  begin
    write('Ingrese codigo del aeropuerto destino: ');
    readln(codAeropuertoD);
    posCodAeropuertoD := buscarPosCod(VCostos, N, codAeropuertoD);
    if posCodAeropuertoD <> 0 then
    begin
       write('Ingrese costo por milla: ');
       readln(C);
       writeln;
       buscarMejorEscala(VCostos, matDistancias, N, posCodAeropuertoO, posCodAeropuertoD, C);
    end
    else
        writeln('No existe ese aeropuerto');
  end
  else
      writeln('No existe ese aeropuerto');
  readln;
end.

