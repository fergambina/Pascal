program ejercicio2;

type
  TRegPieza = record
    tipo: char;
    color: byte;
  end;

  TMTRegPieza = array[1..8,1..8] of TRegPieza;

  procedure inicializarTablero(var matrizTablero: TMTRegPieza);
  var
    i, j: byte;
  begin
    for i := 1 to 8 do
      for j := 1 to 8 do
      begin
        matrizTablero[i,j].color := 0;
        matrizTablero[i,j].tipo := ' ';

      end;
  end;

  procedure armarTablero(var matrizTablero: TMTRegPieza; i, j: byte);
  var
    arch: text;
    fila, columna, color: byte;
    aux, tipo: char;
  begin
    assign(arch, 'datos.txt');
    reset(arch);
    inicializarTablero(matrizTablero);
    matrizTablero[i,j].tipo := 'T';
    matrizTablero[i,j].color := 2;
    while not eof (arch) do
    begin
      readln(arch, fila, columna, tipo, aux, color);
      matrizTablero[fila,columna].tipo := tipo;
      matrizTablero[fila,columna].color := color;
    end;
    close(arch);
  end;

  procedure analizarJugada(matrizTablero: TMTRegPieza; i, j: byte);
  var
    k: byte;
    encontrado: boolean;
  begin
    //Arriba
    encontrado := false;
    k := i - 1;
    while (K >= 1) and (not encontrado) do
    begin
      if matrizTablero[k,j].color <> 0 then
      begin
        if matrizTablero[k,j].color = 1 then
           writeln('Amenaza a ', matrizTablero[k,j].tipo, ' blanca en (', k, ',', j, ')')
        else
          writeln('Defiende a ', matrizTablero[k,j].tipo, ' negra en (', k, ',', j, ')');
        encontrado := true;
      end;
      k := k - 1;
    end;
    //Abajo
    encontrado := false;
    k := i + 1;
    while (K <=8) and (not encontrado) do
    begin
      if matrizTablero[k,j].color <> 0 then
      begin
        if matrizTablero[k,j].color = 1 then
           writeln('Amenaza a ', matrizTablero[k,j].tipo, ' blanca en (', k, ',', j, ')')
        else
          writeln('Defiende a ', matrizTablero[k,j].tipo, ' negra en (', k, ',', j, ')');
        encontrado := true;
      end;
      K := K + 1;
    end;
    //Izquierda
    encontrado := false;
    k := j - 1;
    while (k >= 1) and (not encontrado) do
    begin
      if matrizTablero[i,k].color <> 0 then
      begin
        if matrizTablero[i,k].color = 1 then
           writeln('Amenaza a ', matrizTablero[i,k].tipo, ' blanca en (', i, ',', k, ')')
        else
          writeln('Defiende a ', matrizTablero[i,k].tipo, ' negra en (', i, ',', k, ')');
        encontrado := true;
      end;
      k := k - 1;
    end;
    //Derecha
    encontrado := false;
    k := j + 1;
    while (k <=8) and (not encontrado) do
    begin
      if matrizTablero[i,k].color <> 0 then
      begin
        if matrizTablero[i,k].color = 1 then
           writeln('Amenaza a ', matrizTablero[i,k].tipo, ' blanca en (', i, ',', k, ')')
        else
          writeln('Defiende a ', matrizTablero[i,k].tipo, ' negra en (', i, ',', k, ')');
        encontrado := true;
      end;
      k := k + 1;
    end;
  end;

  procedure mostrarTablero(matrizTablero: TMTRegPieza);
var
  i, j: byte;
  pieza: TRegPieza;
begin
  writeln('    1 2 3 4 5 6 7 8');
  writeln('   -----------------');
  for i := 1 to 8 do
  begin
    write(i:2, ' | ');
    for j := 1 to 8 do
    begin
      pieza := matrizTablero[i,j];
      if pieza.color = 0 then
        write('. ')  // casilla vacía
      else if pieza.color = 1 then
        write(pieza.tipo, ' ')  // pieza blanca
      else
        write(LowerCase(pieza.tipo), ' ');  // pieza negra (minúscula)
    end;
    writeln('|');
  end;
  writeln('   -----------------');
end;


  var
    i, j: byte;
    matrizTablero: TMTRegPieza;

begin
  writeln('=== Ingreso posicion de la torre negra ===');
  write('Ingrese fila del tablero: ');
  readln(i);
  write('Ingrese columna del tablero: ');
  readln(j);
  armarTablero(matrizTablero, i, j);
  writeln;
  mostrarTablero(matrizTablero);
  writeln;
  analizarJugada(matrizTablero, i, j);
  readln();
end.

