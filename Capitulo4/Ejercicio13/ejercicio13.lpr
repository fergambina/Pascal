{
Desarrollar un procedimiento que dada una Hora Inicial (horas, minutos, segundos) y unos
segundos transcurridos, devuelva la Hora Final (en horas, minutos y segundos).
}

program ejercicio13;

procedure calcularHoraFinal(hInicial, mInicial, sInicial, segTranscurridos: integer; var hFinal, mFinal, sFinal: integer);
var
  totalSeg, resto: integer;
begin
  totalSeg := hInicial*3600 + mInicial*60 + sInicial + segTranscurridos;
  totalSeg := totalSeg mod (24*3600); //Si se pasa de 24 hs tomo el resto de los segudos
  hFinal := totalSeg div 3600;
  resto := totalSeg mod 3600;
  mFinal := resto div 60;
  sFinal := resto mod 60;
end;

var
  hInicial, hFinal, mInicial, mFinal, sInicial, sFinal, segTranscurridos: integer;

begin
  writeln('Ingrese la hora inicial (horas, minutos y segundos): ');
  repeat
    writeln('Horas: ');
    readln(hInicial);
  until (hInicial >= 0) and (hInicial < 24);
  repeat
    writeln('Minutos: ');
    readln(mInicial);
  until (mInicial >= 0) and (mInicial < 60);
  repeat
    writeln('Segundos: ');
    readln(sInicial);
  until (sInicial >= 0) and (sInicial < 60);
  repeat
    writeln('Ingrese cantidad de segundos trancurridos: ');
    readln(segTranscurridos);
  until segTranscurridos >= 0;
  calcularHoraFinal(hInicial, mInicial, sInicial, segTranscurridos, hFinal, mFinal, sFinal);
  writeln('La hora final es: ', hFinal, ' horas ', mFinal, ' minutos ', sFinal, ' segundos');
  readln();
end.

