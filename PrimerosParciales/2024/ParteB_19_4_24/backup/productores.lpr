program productores;

const
  maxElem = 10;   //Maxima cantidad de productores

type
  st8 = string[8];  //Tipo DNI
  TVByte = array[1..maxElem] of byte;   //Vectores almacenados

//Almacena los datos para cada productor.
procedure generarDatosProductores(var totalHecSembradas, totalTrigo, totalAvena, totalCebada: TVByte; var N: byte);
var
  dni: st8;
  cantParcelas, totalToneladas, i, cantHectareas: byte;
  tipoCereal: char;
begin
  N := 0;
  write('Ingrese DNI ('999' fin de datos): ');
  readln(dni);
  while dni <> '999' do
  begin
    N := N + 1;
    totalHecSembradas[N] := 0;
    totalTrigo[N] := 0;
    totalAvena[N] := 0;
    totalCebada[N] := 0;
    write('Ingrese cantidad de parcelas: ');
    readln(cantParcelas);
    for i := 1 to cantParcelas do
    begin
      write('Ingrese cantidad de hectareas: ');
      readln(cantHectareas);
      if cantHectareas <> 0 then
         begin
           totalHecSembradas[N] := totalHecSembradas[N] + cantHectareas;
           repeat
             write('Ingrese tipo de cereal (T/A/C): ');
             readln(tipoCereal);
             tipoCereal := upcase(tipoCereal);
           until (tipoCereal = 'T') or (tipoCereal = 'A') or (tipoCereal = 'C');
           repeat
             write('Ingrese total de toneladas cosechadas: ');
             readln(totalToneladas);
           until (totalToneladas > 0);
           case tipoCereal of
           'T' : totalTrigo[N] := totalTrigo[N] + totalToneladas;
           'A' : totalAvena[N] := totalAvena[N] + totalToneladas;
           'C' : totalCebada[N] := totalCebada[N] + totalToneladas;
           end;
         end;
    end; //Fin del for
    write('Ingrese DNI: ');
    readln(dni);
  end; // fin del while
end;


//a)
function cantProductoresUnicoTipoCereal(totalTrigo, totalAvena, totalCebada: TVByte; N: byte): byte;
var
  i, cont: byte;
  unicoTipo: boolean;
begin
  cont := 0;
  for i :=1 to N do
  begin
      unicoTipo := false;
      if totalTrigo[i] > 0 then
         begin
         if totalAvena[i] > 0 then
            unicoTipo := false
         else
             if totalCebada[i] > 0 then
                unicoTipo := false
             else
                 unicoTipo := true
         end
      else
          if totalAvena[i] > 0 then
             begin
                  if totalCebada[i] > 0 then
                     unicoTipo := false
                  else
                      unicoTipo := true;
             end
          else
              if totalCebada[i] > 0 then
                 unicoTipo := true
              else
                  unicoTipo := false;

      if unicoTipo then
         cont := cont + 1;

      unicoTipo := false;
  end;

  cantProductoresUnicoTipoCereal := cont;
end;


//Genera un vector donde se guarda la posicion de cada productor que sembro tres tipos de cereal.
procedure tresTiposDeCereal(totalTrigo, totalAvena, totalCebada: TVByte; N: byte; var tresTipos: TVByte; var K: byte);
var
  i: byte;
begin
  K := 0;
  for i := 1 to N do
      begin
        if (totalTrigo[i] > 0)  and (totalAvena[i] > 0) and (totalCebada[i] > 0) then
           begin
              K := K + 1;
              tresTipos[K] := i;
           end;

      end;
end;


//Genera un vector donde se guarda el valor del total de toneladas coseschadas para cada productor.
procedure generarTotalDeToneladas(totalTrigo, totalAvena, totalCebada: TVByte; N: byte; var totalToneladas: TVByte);
var
  i: byte;
begin
  for i := 1 to N do
      totalToneladas[i] := totalTrigo[i] + totalAvena[i] + totalCebada[i];
end;


//b)
function hanSuperadoUnRindeX(totalHecSembradas, totalToneladas, tresTipos: TVByte; N, K, X: byte): boolean;
var
  i, cont: byte;
begin
     cont := 0;
     for i := 1 to K do
         begin
           if (totalHecSembradas[tresTipos[i]] / totalToneladas[tresTipos[i]]) > X then
              cont := cont + 1;
         end;
     if cont = K then
        hanSuperadoUnRindeX := true
     else
         hanSuperadoUnRindeX := false;
end;

var
   totalHecSembradas, totalTrigo, totalAvena, totalCebada, tresTipos, totalToneladas: TVByte;
   N, X, K: byte;


begin
  generarDatosProductores(totalHecSembradas, totalTrigo, totalAvena, totalCebada, N);
  writeln('Cantidad de productores que sembraron un solo tipo de cereal: ',cantProductoresUnicoTipoCereal(totalTrigo, totalAvena, totalCebada, N));
  repeat
    write('Ingres un rinde: ');
    readln(X);
  until X > 0;
  tresTiposDeCereal(totalTrigo, totalAvena, totalCebada, N, tresTipos, K);
  generarTotalDeToneladas(totalTrigo, totalAvena, totalCebada, N, totalToneladas);
  if hanSuperadoUnRindeX(totalHecSembradas, totalToneladas, tresTipos, N, K, X) then
     writeln('Todos los productores han superado el rinde ingresado ')
  else
      writeln('No todos o ningun productor ha superado el rinde ingresado');
  readln();

end.

