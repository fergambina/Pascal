{}


program ejercicio1;

const
  maxInterpretes = 50;
  maxCanciones = 50;
  maxGeneros = 6;

type
  st5 = string[5];
  TRegInterprete = record
    codInterprete: st5;
    genero: byte;
  end;
  TMWord = array[1..maxCanciones, 1..maxInterpretes] of word;
  TVTRegInterprete = array[1..maxInterpretes] of TRegInterprete;
  TVByte = array[1..maxGeneros] of byte;

  //CARGA DE DATOS
  procedure cargarDatos(var matDuracionCanciones: TMWord; var VInterpretes: TVTRegInterprete; var N, M: byte);
  var
    arch: text;
    ganoPremio, aux: char;
    i: byte;
  begin
    assign(arch, 'interpretes.txt');
    reset(arch);
    readln(arch, N);
    M := 0;
    while not eof(arch) do
    begin
      read(arch, VInterpretes[M + 1].codInterprete, VInterpretes[M + 1].genero);
      for i := 1 to N do
          read(arch, matDuracionCanciones[i, M + 1]);
      readln(arch, aux, ganoPremio);
      if ganoPremio = 'S' then
         M := M + 1;
    end;
    close(arch);
  end;

  procedure mostrarDatos(matDuracionCanciones: TMWord; VInterpretes: TVTRegInterprete; N, M: byte);
  var
    i, j: byte;
  begin
    writeln('Listado de Interpretes que ganaron premio y sus canciones:');
    writeln('------------------------------------------------------------');
    for j := 1 to M do
    begin
      writeln('Interprete ', j, ':');
      writeln('  Codigo: ', VInterpretes[j].codInterprete);
      writeln('  Genero: ', VInterpretes[j].genero);
      writeln('  Duraciones de canciones:');
      for i := 1 to N do
        writeln('    Cancion ', i, ': ', matDuracionCanciones[i, j], ' segundos');
      writeln;
    end;
  end;



  //PUNTO A

  function cantInterpretesSuperanTDuracion(matDuracionCanciones: TMWord; N, M: byte; T: word): byte;
  var
    i, j, cont: byte;
  begin
    cont := 0;
    for j := 1 to M do
    begin
      i := 1;
      while (i < N) and (matDuracionCanciones[i,j] > T) do
            i := i + 1;
      if (matDuracionCanciones[i,j] > T) then
         cont := cont + 1;
    end;
    cantInterpretesSuperanTDuracion := cont;
  end;

  //PUNTO B

  function obtenerPromedio(matDuracionCanciones: TMWord; N, M: byte): real;
  var
    acumDuracion: word;
    i, j: byte;
  begin
    acumDuracion := 0;
    for i := 1 to N do
        for j := 1 to M do
            acumDuracion := acumDuracion + matDuracionCanciones[i,j];
    obtenerPromedio := acumDuracion / (N * M);
  end;

  function obtenerPosMayorDuracion(matDuracionCanciones: TMWord; N, j: byte): byte;
  var
    i, posMayorDur: byte;
    mayorDur: word;
  begin
    mayorDur := 0;
    posMayorDur := 0;
    for i := 1 to N do
        if matDuracionCanciones[i,j] > mayorDur then
           begin
             mayorDur := matDuracionCanciones[i,j];
             posMayorDur := i;
           end;
    obtenerPosMayorDuracion := posMayorDur;
  end;

  procedure generarArreglo(matDuracionCanciones: TMWord; VInterpretes: TVTRegInterprete; N, M: byte; var vec: TVTRegInterprete; var K: byte);
  var
    j: byte;
    prom: real;
    posMayorDur: byte;
  begin
    prom := obtenerPromedio(matDuracionCanciones, N, M);
    K := 0;
    for j := 1 to M do
    begin
      posMayorDur := obtenerPosMayorDuracion(matDuracionCanciones, N, j);
      if matDuracionCanciones[posMayorDur, j] > prom then
         begin
           K := K + 1;
           vec[K] := VInterpretes[j];
         end;
    end;
  end;

  procedure mostrarArregloGenerado(vec: TVTRegInterprete; K: byte);
  var
    i: byte;
  begin
    for i := 1 to K do
        writeln(vec[i].codInterprete, ' ', vec[i].genero);
    writeln;
  end;


  //PUNTO C

  procedure cancionesPorGenero(VInterpretes: TVTRegInterprete; N, M: byte);
  var
    aux: TVByte;
    j, genero: byte;
  begin
    for genero := 1 to maxGeneros do
        aux[genero] := 0;
    for j := 1 to M do
    begin
         genero := VInterpretes[j]. genero;
         aux[genero] := aux[genero] + N;
    end;
    writeln('Cantidad total de canciones por genero: ');
    for j := 1 to maxGeneros do
        writeln('Genero: ', j, ' Total canciones: ', aux[j]);
  end;

 var
   matDuracionCanciones: TMWord;
   N, M, K: byte;
   VInterpretes, vec: TVTRegInterprete;
   T: word;

begin
  cargarDatos(matDuracionCanciones, VInterpretes, N, M);
  mostrarDatos(matDuracionCanciones, VInterpretes, N, M);
  writeln;
  write('Ingrese umbral de duracion T (en segundos): ');
  readln(T);
  writeln('==> Cantidad de interpretes que superan en todas sus canciones una duracion de ', T, ' segundos: ', cantInterpretesSuperanTDuracion(matDuracionCanciones, N, M, T));
  generarArreglo(matDuracionCanciones, VInterpretes, N, M, vec, K);
  mostrarArregloGenerado(vec, K);
  cancionesPorGenero(VInterpretes, N, M);
  readln;
end.

