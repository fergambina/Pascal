program noticias;

const
  maxCadenas = 10;
  maxTipoNoticias = 10;

type
  st3 = string[3];
  st10 = string[10];
  TVSt3 = array[1..maxCadenas] of st3;
  TVSt10 = array[1..maxTipoNoticias] of st10;
  TMByte = array[1..maxCadenas, 1..maxTipoNoticias] of byte;

  procedure leerCadenas(var VCadenas: TVSt3; var N: byte);
  var
    arch: text;
  begin
    assign(arch, 'cadNoticias.txt');
    reset(arch);
    N := 0;
    while not eof (arch) do
    begin
      N := N + 1;
      readln(arch, VCadenas[N]);
    end;
    close(arch);
  end;

  procedure leerTipoNoticias(var VTipoNoticias: TVSt10; var M: byte);
  var
    arch: text;
    aux: char;
    codNoticia: byte;
    descripcion: st10;
  begin
    assign(arch, 'tipoNoticias.txt');
    reset(arch);
    M := 0;
    while not eof(arch) do
    begin
      readln(arch, codNoticia, aux, descripcion);
      VTipoNoticias[codNoticia] := descripcion;
      if codNoticia > M then
         M := codNoticia;
    end;
    close(arch);
  end;

  function buscarPosCodCadena(VCadenas: TVSt3; N: byte; codCadena: st3): byte;
  var
    i: byte;
  begin
    i := 1;
    while (i <= N) and (VCadenas[i] <> codCadena) do
          i := i + 1;
    if (i <= N) then
       buscarPosCodCadena := i
    else
        buscarPosCodCadena := 0;
  end;

  procedure inicializarTMByte(var mat: TMByte; N, M: byte);
  var
    i, j: byte;
  begin
    for i := 1 to N do
        for j := 1 to M do
            mat[i,j] := 0;
  end;

  procedure leerCoberturas(var coberturas: TMByte; VTipoNoticias: TVSt10; VCadenas: TVSt3; N, M: byte);
  var
    arch: text;
    posCodCadena, cantNotas, codNoticia: byte;
    codCadena: st3;
  begin
    assign(arch, 'coberturas.txt');
    reset(arch);
    inicializarTMByte(coberturas, N, M);
    while not eof (arch) do
    begin
      readln(arch, codCadena, codNoticia, cantNotas);
      posCodCadena := buscarPosCodCadena(VCadenas, N, codCadena);
      if posCodCadena <> 0 then
         coberturas[posCodCadena, codNoticia] := coberturas[posCodCadena, codNoticia] + cantNotas;
    end;
    close(arch);
  end;
   procedure mostrarCoberturasEnMatriz(coberturas: TMByte; VCadenas: TVSt3; VTipoNoticias: TVSt10; N, M: byte);
  var
    i, j: byte;
  begin
    writeln;
    writeln('MATRIZ DE COBERTURAS');
    write('':8);
    // Mostrar encabezado de tipos de noticias
    for j := 1 to M do
      write(VTipoNoticias[j]:10);
    writeln;

    // Mostrar cada fila con nombre de cadena y sus coberturas
    for i := 1 to N do
    begin
      write(VCadenas[i]:8);
      for j := 1 to M do
        write(coberturas[i,j]:10);
      writeln;
    end;
  end;


var
  VCadenas: TVSt3;
  coberturas: TMByte;
  VTipoNoticias: TVSt10;
  N, M: byte;

begin
  leerCadenas(VCadenas, N);
  leerTipoNoticias(VTipoNoticias, M);
  leerCoberturas(coberturas, VTipoNoticias, VCadenas, N, M);
  mostrarCoberturas(coberturas, VCadenas, VTipoNoticias, N, M);
  readln;
end.

