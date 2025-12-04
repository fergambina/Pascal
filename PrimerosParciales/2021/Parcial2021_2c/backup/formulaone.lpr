program formulaone;

const
maxElem = 20;

type
  st16 = string[16];
  TVSt16 = array[1..maxElem] of st16;
  TVByte = array[1..maxElem] of byte;
  TVReal = array[1..maxElem] of real;

 function buscaPosCorredor(corredores: TVSt16; N: byte; nombreCorredor: st16): byte;
 var
   i: byte;
 begin
   i := 1;
   while (i <= N) and (corredores[i] <> nombreCorredor) do
         i := i + 1;
   if (i <= N) then
      buscaPosCorredor := i
   else
     buscaPosCorredor := 0;
 end;

procedure inicializarTVByte(var vec: TVByte);
var
  i: byte;
begin
  for i := 1 to maxElem do
      vec[i] := 0;
end;

procedure informacionCompetencia(var corredores: TVSt16; var escuderia, cantVueltas: TVByte;  var tiempoPromedio: TVReal; var N: byte);
var
  arch: text;
  nombreCorredor: st16;
  codigoEscuderia, tiempoVuelta, posCorredor, i: byte;
  tiempo: TVByte;
begin
  assign(arch, 'competencia.txt');
  reset(arch);
  inicializarTVByte(tiempo);     //ESTAN BIEN INICIALIZADOS???
  inicializarTVByte(cantVueltas);
  N := 0;
  while not eof(arch) do
  begin
    readln(arch, nombreCorredor, codigoEscuderia, tiempoVuelta);
    posCorredor := buscaPosCorredor(corredores, N, nombreCorredor);
    if posCorredor <> 0 then
       begin
         tiempo[posCorredor] := tiempo[posCorredor] + tiempoVuelta;
         cantVueltas[posCorredor] := cantVueltas[posCorredor] + 1;
       end
    else
        begin
          N := N + 1;
          corredores[N] := nombreCorredor;
          escuderia[N] := codigoEscuderia;
          tiempo[N] := tiempo[N] + tiempoVuelta;
         cantVueltas[N] := cantVueltas[N] + 1;
        end;
  end;
  close(arch);
  for i := 1 to N do
      tiempoPromedio[i] := tiempo[i] / cantVueltas[i];
end;

procedure escribirInformacionCompetencia(corredores: TVSt16; escuderia, cantVueltas: TVByte; tiempoPromedio: TVReal; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
      writeln(corredores[i]:16,' ', escuderia[i], ' ', tiempoPromedio[i]:5:2,' ', cantVueltas[i]);
end;

procedure vueltasPorEscuderia(escuderia, cantVueltas: TVByte; N: byte);
var
  i, cantMercedes, cantMcClaren, cantFerrari, cantWilliams: byte;
begin
  cantMercedes := 0;
  cantMcClaren := 0;
  cantFerrari := 0;
  cantWilliams := 0;
  for i := 1 to N do
      case escuderia[i] of
      1: cantMercedes := cantMercedes + cantVueltas[i];
      2: cantMcClaren := cantMcClaren + cantVueltas[i];
      3: cantFerrari := cantFerrari + cantVueltas[i];
      4: cantWilliams := cantWilliams + cantVueltas[i];
      end;
  writeln('Mercedes: ', cantMercedes, ' vueltas');
  writeln('McClaren: ', cantMcClaren, ' vueltas');
  writeln('Ferrari: ', cantFerrari, ' vueltas');
  writeln('Williams: ', cantWilliams, ' vueltas');
end;

function primerPuesto(corredores: TVSt16; tiempoPromedio: TVReal; cantVueltas: TVByte; N: byte): st16;
var
  i, pos: byte;
begin
  pos := 1;
  for i := 2 to N do
      if tiempoPromedio[i] < tiempoPromedio[pos] then
         pos := i
      else
          if tiempoPromedio[i] = tiempoPromedio[pos] then
             if cantVueltas[i] > cantVueltas[pos] then
                pos := i;

  primerPuesto := corredores[pos];
end;

function corredoresDeEscuderiaRealizanMenorTiempo(escuderias: TVByte; tiempoPromedio: TVReal; N, codigoEscuderia, segundos: byte): boolean;
var
  i: byte;
  pasa: boolean;
begin
  pasa := true;          //optimizar con un while
  for i := 1 to N do
      begin
       if escuderias[i] = codigoEscuderia then
          begin
            if tiempoPromedio[i] > segundos then
              pasa := false
          end;
      end;
  corredoresDeEscuderiaRealizanMenorTiempo := pasa;
end;

function corredoresDeEscuderiaRealizanMenorTiempo(escuderias: TVByte; tiempoPromedio: TVReal; N, codigoEscuderia, segundos: byte): boolean;
var
  i: byte;
  pasa: boolean;
begin
  pasa := true;          //optimizar con un while
  while (i <= N) and pasa do
  begin
       if escuderias[i] = codigoEscuderia then
         if VTiempoProm[i] > T then
           pasa := false;
  end;
  corredoresDeEscuderiaRealizanMenorTiempo := pasa;
end;

var
  corredores: TVSt16;
  escuderia, cantVueltas: TVByte;
  tiempoPromedio: TVReal;
  N, codigoEscuderia, segundos: byte;

begin
  informacionCompetencia(corredores,escuderia,cantVueltas,tiempoPromedio,N);
  escribirInformacionCompetencia(corredores,escuderia,cantVueltas,tiempoPromedio,N);
  writeln();
  vueltasPorEscuderia(escuderia, cantVueltas, N);
  writeln();
  writeln('Ganador de la carrera (primer puesto): ', primerPuesto(corredores, tiempoPromedio, cantVueltas, N));
  writeln();
  repeat
    writeln('Codigos de escuderia: ');
    writeln('1 - Mercedes');
    writeln('2 - McClaren');
    writeln('3 - Ferrari');
    writeln('4 - Williams');
    write('Ingrese codigo: ');
    readln(codigoEscuderia);
  until (codigoEscuderia >= 1) and (codigoEscuderia <= 4);
  repeat
    write('Ingrese un tiempo (en segundos): ');
    readln(segundos);
  until (segundos > 0);
  if corredoresDeEscuderiaRealizanMenorTiempo(escuderia, tiempoPromedio, N, codigoEscuderia, segundos) then
     writeln('Todos los corredores de la escuderia ingresada realizaron un tiempo menor o igual al ingresado')
  else
    writeln('No todos los corredores de la escuderia ingresada realizaron un timepo menor o igual al ingresado');
  readln();
end.

