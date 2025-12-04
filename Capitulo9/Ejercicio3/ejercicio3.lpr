program ejercicio3;

const
  MAX_EXCURSION = 50;
  CENTINELA = 'ZZZ';

type
  st3 = string[3];
  st15 = string[15];
  TVSt3 = array[0..MAX_EXCURSION - 1] of st3;
  TRExcursion = record
    codExcursion: st3;
    descripcion: st15;
    precioBase, precioComida: real;
  end;
  TRBoleto = record
    codExcursion: st3;
    numBoleto: word;
    incluyeComida: char;
  end;
  TArExcursiones = file of TRExcursion;
  TArBoletos = file of TRBoleto;

  procedure grabaExcursiones(var excursiones: TArExcursiones);
  var
    arch: text;
    RE: TRExcursion;
    aux: char;
  begin
    assign(arch, 'excursiones.txt');
    reset(arch);
    rewrite(excursiones);
    while not eof (arch) do
    begin
      readln(arch, RE.codExcursion, aux, RE.descripcion, RE.precioBase, RE.precioComida);
      write(excursiones, RE);
    end;
    RE.codExcursion:= CENTINELA;
    write(excursiones, RE);
    close(arch);
    close(excursiones);
  end;

  procedure listaExcursiones(var excursiones: TArExcursiones);
  var
    RE: TRExcursion;
  begin
    reset(excursiones);
    writeln('Listado de excursiones: ');
    writeln('---------------------------------------------------------');
    writeln('Cod  | Descripcion    | Precio base | Precio de la comida');
    writeln('---------------------------------------------------------');
    read(excursiones, RE);
    while RE.codExcursion <> CENTINELA do
    begin
      writeln(RE.codExcursion:5, RE.descripcion:18, RE.precioBase:13:2, RE.precioComida:20:2);
      read(excursiones, RE);
    end;
    close(excursiones);
  end;

  procedure grabaBoletos(var boletos: TArBoletos);
  var
    arch: text;
    RB: TRBoleto;
    aux: char;
  begin
    assign(arch, 'boletos.txt');
    reset(arch);
    rewrite(boletos);
    while not eof (arch) do
    begin
      readln(arch, RB.codExcursion, RB.numBoleto, aux, RB.incluyeComida);
      write(boletos, RB);
    end;
    RB.codExcursion := CENTINELA;
    write(boletos, RB);
    close(arch);
    close(boletos);
  end;

  procedure listaBoletos(var boletos: TArBoletos);
  var
    RB: TRBoleto;
  begin
    reset(boletos);
    writeln('Listado de boletos: ');
    writeln('----------------------------------------');
    writeln('Cod  | Numero de Boleto | Incluye comida');
    writeln('----------------------------------------');
    read(boletos, RB);
    while RB.codExcursion <> CENTINELA do
    begin
      writeln(RB.codExcursion:5, RB.numBoleto:14, RB.incluyeComida:14);
      read(boletos, RB);
    end;
    close(boletos);
  end;

  procedure cargaTablaCodExcursiones(var excursiones: TArExcursiones; var tablaCodExcursiones: TVSt3);   //Es necesario indicar el N de la tabla?
  var
    RE: TRExcursion;
    i: byte;
  begin
    i := 0;
    reset(excursiones);
    read(excursiones, RE);
    while RE.codExcursion <> CENTINELA do
    begin
      tablaCodExcursiones[i] := RE.codExcursion;
      i := i + 1;
      read(excursiones, RE);
    end;
    close(excursiones);
  end;

  procedure listaTablaExcursiones(tablaCodExcursiones: TVSt3);
  var
    i: byte;
  begin
    writeln('--------------------------------');
    writeln('Tabla de codigos de excursiones: ');
    writeln('--------------------------------');
    for i := 0 to MAX_EXCURSION - 1 do
    begin
      if tablaCodExcursiones[i] <> '' then
         writeln(tablaCodExcursiones[i]);
    end;
  end;

  function buscarPosCodExcursion(tablaCodExcursiones: TVSt3; codExcursion: st3): byte;
  var
    i: byte;
  begin
    i := 0;
    while tablaCodExcursiones[i] <> codExcursion do
          i := i + 1;
    buscarPosCodExcursion := i;
  end;

  procedure listado(var boletos: TArBoletos; var excursiones: TArExcursiones; tablaCodExcursiones: TVSt3);
  var
    RB: TRBoleto;
    RE: TRExcursion;
    cantBoletos, cantComida, cantTuristas, cantTuristasConComida: word;
    montoTotal: real;
    codExcursionActual: st3;
    porc: real;
  begin
    reset(boletos);
    reset(excursiones);
    read(boletos, RB);
    cantTuristas := 0;
    cantTuristasConComida := 0;
    writeln('--------------------------------------------------------------------------');
    writeln('Excursion       | Cantidad de boletos | Cantidad de comida | Monto Total |');
    writeln('--------------------------------------------------------------------------');
    while not eof (boletos) do
    begin
      cantBoletos := 0;
      cantComida := 0;
      montoTotal := 0;
      codExcursionActual := RB.codExcursion;
      seek(excursiones, buscarPosCodExcursion(tablaCodExcursiones, codExcursionActual));
      read(excursiones, RE);
      while codExcursionActual = RB.codExcursion do
      begin
        cantBoletos := cantBoletos + 1;
        if RB.incluyeComida = 'S' then
           cantComida := cantComida + 1;
        montoTotal := montoTotal + RE.precioBase + RE.precioComida;
        read(boletos, RB);
      end;
      writeln(RE.descripcion, cantBoletos:10, cantComida:20, montoTotal:25:2);
      cantTuristas := cantTuristas + cantBoletos;
      cantTuristasConComida := cantTuristasConComida + cantComida;
    end;
    close(excursiones);
    close(boletos);
    writeln('% de turistas que contrataron excursion con comida: ', ((cantTuristasConComida/cantTuristas)*(100)):5:2);
  end;

  var
    excursiones: TArExcursiones;
    boletos: TArBoletos;
    tablaCodExcursiones: TVSt3;

begin
  assign(excursiones, 'excursiones.dat');
  assign(boletos, 'boletos.dat');
  grabaExcursiones(excursiones);
  listaExcursiones(excursiones);
  writeln;
  grabaBoletos(boletos);
  listaBoletos(boletos);
  cargaTablaCodExcursiones(excursiones, tablaCodExcursiones);
  listaTablaExcursiones(tablaCodExcursiones);
  writeln;
  listado(boletos, excursiones, tablaCodExcursiones);
  readln();
end.

