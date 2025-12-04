program Ejercicio4;   //PREGUNTAR CODIGO

var
  dia1, dia2, mes1, mes2, fechaAntigua, mesAntiguo: byte;
  anio1, anio2: word;

begin
  write('Ingrese la primer fecha (dia, mes, año): ');
  readln(dia1,mes1,anio1);
  write('Ingrese la segunda fecha (dia, mes, año): ');
  readln(dia2,mes2,anio2);
  if anio1=anio2 then
     if mes1=mes2 then
        if dia1=dia2 then
        begin
           write('Las fechas son iguales');
           fechaAntigua:=1;
        end
        else
            if dia1<dia2 then
            begin
               write('La primer fecha ingresada es mas antigua ');
               fechaAntigua:=1;
            end
            else
            begin
              write('La segunda fecha ingresada es mas antigua ');
              fechaAntigua:=2;
            end
     else
         if mes1<mes2 then
         begin
            write('La primer fecha ingresada es mas antigua ');
            fechaAntigua:=1;
         end
         else
         begin
           write('La segunda fecha ingresada es mas antigua ');
           fechaAntigua:=2;
         end
  else
      if anio1<anio2 then
      begin
         write('La primer fecha ingresada es mas antigua ');
         fechaAntigua:=1;
      end
      else
      begin
        write('La segunda fecha ingresada es mas antigua ');
        fechaAntigua:=2;
      end;

  if fechaAntigua=1 then
     mesAntiguo:=Mes1
  else
    mesAntiguo:=Mes2;

  case mesAntiguo of
  1,2,3: writeln(' y pertenece/n al primer trismtre.');
  4,5,6: writeln(' y pertenece/n al segundo trimestre.');
  7,8,9: writeln(' y pertenece/n al tercer trimestre.');
  10,11,12: writeln(' y pertenece/n al cuarto trimestre');
  end;

  readln();

end.

