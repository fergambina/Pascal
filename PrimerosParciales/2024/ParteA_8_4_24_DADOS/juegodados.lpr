program juegodados;

type
  st10 = string[10];

var
  N, i, dado1, dado2, puntaje, X, contMenorX, contDe6, tirada: byte;
  nombre: st10;
  arch: text;
  salio6: boolean;

begin
  contMenorX := 0;
  contDe6 := 0;
  assign(arch,'juego.txt');
  reset(arch);
  write('Ingrese puntaje (X): ');
  readln(X);
  if not eof (arch) then
     readln(arch, N);
  readln(arch, nombre);
  while nombre <> 'XXX' do
  begin
    puntaje := 0;
    salio6 := false;
    for i := 1 to N do
        begin
          readln(arch, dado1, dado2);
          tirada := dado1 + dado2;
          if dado1 = dado2 then
             tirada := 3*tirada
          else
            if (abs(dado1 - dado2) = 1) then
               tirada := 2*tirada;
          puntaje := puntaje + tirada;
          if not salio6 then
             if (dado1 = 6) or (dado2 = 6) then
                salio6 := true;
        end; //Fin del for
    writeln('Puntaje obtenido por el jugador ', nombre, ' : ', puntaje, ' puntos.');
    if puntaje < X then
       begin
         contMenorX := contMenorX + 1;
         if salio6 then
            contDe6 := contDe6 + 1;
       end;
    readln(arch, nombre);
  end; //Fin del while
  if contMenorX <> 0 then
     writeln('Porcentaje de jugadores (de los que obtuvieron total menor a X) que en alguna tirada sacaron 6 en uno o ambos dados: ', ((contDe6/contMenorX)*100):5:2)
  else
    writeln('Ningun jugador obtuvo puntaje menor a ', X);
  readln();
end.

