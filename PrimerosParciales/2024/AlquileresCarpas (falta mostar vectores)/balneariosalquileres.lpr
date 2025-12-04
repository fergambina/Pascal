program balneariosalquileres;

const
  maxElem = 9;  //Numero maximo de cantidad de pasillos

type
  TVWord = array[1..maxElem] of word;
  TVReal = array[1..maxElem] of real;

procedure inicializarTVWord(var vec: TVWord);
var
  i: byte;
begin
  for i := 1 to maxElem do
      vec[i] := 0;
end;

procedure inicializarImporteRecaudado(var importeRecaudado: TVReal);
var
  i: byte;
begin
  for i := 1 to maxElem do
      importeRecaudado[i] := 0;
end;

procedure generarPasillos(var acumDeAlquileres: TVWord; var importeRecaudado: TVReal; var porcClientesVIP: TVreal; var N: byte);
var
  arch: text;
  precioPorDia, importe: real;
  numeroCarpa, cantDias, pasillo, maxPasillo: word;
  tipoCliente, aux: char;
  cantClientes, cantClientesVIP: TVWord;
  i: byte;
begin
  assign(arch, 'alquileres.txt');
  reset(arch);
  inicializarTVWord(acumDeAlquileres);
  inicializarImporteRecaudado(importeRecaudado);
  inicializarTVWord(cantClientes);
  inicializarTVWord(cantClientesVIP);
  maxPasillo := 0;
  if not eof(arch) then
     readln(arch, precioPorDia);
  while not eof (arch) do
  begin
    read(arch, numeroCarpa, cantDias, aux, tipoCliente);
    pasillo := numeroCarpa div 100;
    if pasillo > maxPasillo then
       maxPasillo := pasillo;
    cantClientes[pasillo] := cantClientes[pasillo] + 1;
    acumDeAlquileres[pasillo] := acumDeAlquileres[pasillo] + cantDias;
    importe := precioPorDia*cantDias;
    if cantDias = 120 then
       importe := importe - (importe*30)/100
    else
      if cantDias > 62 then
         importe := importe - (importe*30)/100
      else
        if cantDias > 31 then
           importe := importe - (importe*10)/100;
    case tipoCliente of
    'P': importe := importe - (importe*10)/100;
    'V':
      begin
      importe := importe - (importe*20)/100;
      cantClientesVIP[pasillo]:= cantClientesVIP[pasillo] + 1;
      end;
    end; //Fin del case
    importeRecaudado[pasillo] := importeRecaudado[pasillo] + importe;
    readln(arch);
  end; //Fin del while
  N := maxPasillo;
  close(arch);
  // Calculo % VIP por pasillo (evitando división por cero)
  for i := 1 to N do
    if cantClientes[i] > 0 then
      porcClientesVIP[i] := (cantClientesVIP[i] / cantClientes[i]) * 100
    else
      porcClientesVIP[i] := 0;
end;

procedure escribir(acumDeAlquileres: TVWord; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
      writeln('Para el pasillo ', i, ' se alquilaron : ', acumDeAlquileres[i], ' dias');
  writeln();
end;

procedure imprimirPorcClientesVIP(porcClientesVIP: TVReal; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
      writeln('Para el pasillo ', i, ' el porcentaje de clientes VIP es: ', porcClientesVIP[i]:0:2, '%');
  writeln();
end;


function pasilloMenorDiasAlquilados(acumDeAlquileres: TVWord; importeRecaudado: TVReal; N: byte): byte;
var
  i, pos: byte;
begin
  pos := 1;
  for i := 2 to N do
      begin
        if acumDeAlquileres[i] < acumDeAlquileres[pos] then
           pos := i
        else
          if acumDeAlquileres[i] = acumDeAlquileres[pos] then
             if importeRecaudado[i] < importeRecaudado[pos] then
                pos := i
             else
               if (importeRecaudado[i] = importeRecaudado[pos]) and (i > pos) then
                  pos := i;

      end;
  pasilloMenorDiasAlquilados := pos;
end;

function promedioPorPasillo(importeRecaudado, porcClientesVip: TVReal; N: byte; X: real): real;
var
  i, cont: byte;
  suma: real;
begin
  suma := 0;
  cont := 0;
  for i := 1 to N do
      if porcClientesVIP[i] > X then
         begin
           suma := suma + importeRecaudado[i];
           cont := cont + 1;
         end;
  if cont > 0 then
     promedioPorPasillo := (suma/cont)
  else
      promedioPorPasillo := 0;
end;

function posPasilloQueTieneMasDe30PorCientoClientesVip(porcClientesVip: TVReal; N: byte): byte;
var
  i: byte;
begin
  i := 1;
  while (i <= N) and (porcClientesVip[i] <= 30) do
    i := i + 1;
  if (i <= N) then
    posPasilloQueTieneMasDe30PorCientoClientesVip := i
  else
    posPasilloQueTieneMasDe30PorCientoClientesVip := 0;
end;


var
  acumDeAlquileres: TVWord;
  importeRecaudado, porcClientesVip: TVReal;
  N, pos: byte;
  X: real;

begin
  generarPasillos(acumDeAlquileres, importeRecaudado, porcClientesVip, N);
  escribir(acumDeAlquileres,N);
  writeln('Pasillo con menor acumulado de dias alquilados: ', pasilloMenorDiasAlquilados(acumDeAlquileres, importeRecaudado, N));
  imprimirPorcClientesVIP(porcClientesVIP, N);
  repeat
    write('Ingrese porcentaje de clientes VIP: ');
    readln(X);
  until (X >= 0) and (X <= 100);
  writeln('La recaudacion promedio por pasillo para los pasillos con mas de ', X:5:2, '% de clientes vip es ', promedioPorPasillo(importeRecaudado, porcClientesVIP, N, X):5:2);
  pos := posPasilloQueTieneMasDe30PorCientoClientesVip(porcClientesVip, N);
  if pos <> 0 then
    writeln('El primer pasillo con mas de 30% de clientes VIP es: ', pos)
  else
    writeln('Ningún pasillo tiene mas de 30% de clientes VIP.');
  readln();
end.



{function pasilloMenorDiasAlquilados(acumDeAlquileres: TVWord; N: byte): byte;
var
  i, posMenorAcumulado: byte;
begin
  posMenorAcumulado := 1;
  menorAcumulado := acumDeAlquilados[posMenorAcumulado];
  cont := 1;
  K := 1;
  alquileresRepetidos[K] := posMenorAcumulado;
  for i := 2 to N do
      if acumDeAlquileres[i] < menorAcumulado then
         begin
           posMenorAcumulado := i;
           menorAcumulado := acumDeAlquilados[posMenorAcumulado];
           cont := 1;
           K := 1;
           alquileresRepetidos[K] := posMenorAcumulado;
         end
      else
          if acumDeAlquileres[i] = menorAcumulado then
             begin
               cont := cont + 1
               K := K + 1;
               alquileresRepetidos[K] := i;
             end;
  if cont = 1 then
     posMenorAcumulado := alquileresRepetidos[cont]
  else
    begin
      i := 1;
      posMenorRecaudacion := i;
      menorRecaudacion := importeRecaudado[posMenorRecaudacion];
      for i := 2 to K do
          if importeRecaudado[alquileresRepetidos[i]] < menorRecaudacion then
             begin
               menorRecaudacion := importeRecaudado[alquileresRepetidos[i]];
               posMenorRecaudacion := alquileresRepetidos[i];
             end
          else
              if importeRecaudado[alquileresRepetidos[i]] = menorRecaudacion then
                 begin
                   posMenorRecaudaicon := alquileresRepetidos[i];
                 end;
    end;

end;        }


