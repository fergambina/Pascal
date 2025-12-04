program ejercicio6;

var
  letra1, letra2, letra3, aux: char;

begin
  //Alternativa secuencial
  write('Ingrese una letra: ');
  readln(letra1);
  write('Ingrese una letra: ');
  readln(letra2);
  write('Ingrese una letra: ');
  readln(letra3);
  if letra1>letra2 then  //Comparo la primer letra con la segunda letra.
  begin
    aux:=letra1;
    letra1:=letra2;
    letra2:=aux;
  end;
  if letra2>letra3 then  //Comparo la segunda letra con la tercer letra.
  begin
    aux:=letra2;
    letra2:=letra3;
    letra3:=aux;
  end;
  if letra1>letra2 then   //Comparo nuevamente la primer letra con la segunda letra.
  begin
    aux:=letra1;
    letra1:=letra2;
    letra2:=aux;
  end;
  writeln('Letras ordenadas: ', letra1, letra2, letra3);
  //Alternativa anidada con expresiones lógicas compuestas
  write('Ingrese una letra: ');
  readln(letra1);
  write('Ingrese una letra: ');
  readln(letra2);
  write('Ingrese una letra: ');
  readln(letra3);
  if (letra1>letra2) and (letra1>letra3) then
     if (letra3>letra2) then
        writeln('Letras ordenadas: ', letra2,letra3,letra1)
     else
       writeln('Letras ordenadas: ', letra3,letra2,letra1)
  else
      if (letra2>letra1) and (letra2>letra3) then
         if (letra1>letra3) then
            writeln('Letras ordenadas: ',letra3,letra1,letra2)
         else
          writeln('Letras ordenadas: ', letra1, letra3, letra2)
      else
          if (letra3>letra1) and (letra3>letra2) then
             if (letra1>letra2) then
                writeln('Letras ordendas: ', letra2,letra1,letra3)
             else
                 writeln('Letras ordenadas: ', letra1,letra2,letra3);
  //Alternativas anidadas con expresiones lógicas simples
  write('Ingrese una letra: ');
  readln(letra1);
  write('Ingrese una letra: ');
  readln(letra2);
  write('Ingrese una letra: ');
  readln(letra3);
  if (letra1<=letra2) then
     if (letra1<=letra3) then
        if (letra2<=letra3) then
           writeln('Letras ordenadas: ', letra1,letra2,letra3)
        else
            writeln('Letras ordenadas: ', letra1,letra3,letra2)
     else
         writeln('Letras ordenadas: ',letra3,letra1,letra2)
  else
      if(letra2<=letra3) then
         if(letra1<=letra3) then
            writeln('Letras ordenadas: ', letra2,letra1,letra3)
         else
             writeln('Letras ordendas: ', letra2,letra3,letra1)
      else
          writeln('Letras ordendas: ',letra3,letra2,letra1);

  readln();

end.

