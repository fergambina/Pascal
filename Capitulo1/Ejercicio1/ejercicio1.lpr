program ejercicio1;

const
  BLANCO = 4.5;
  NEGRO = 9.5;

var
  N, LitrosBlanco, LitrosNegro: real;

begin
  //Para el caso A
  writeln('Ingrese cantidad en litros de pintura blanca: ');
  readln(LitrosBlanco);
  LitrosNegro:= (LitrosBlanco*NEGRO)/BLANCO;
  writeln('La cantidad de pintura blanca en litros que necesita para formar el color gris mara es: ', LitrosNegro:4:2); //Cantidad de digitos a mostrar y cantidad de decimales
  //Para el caso B
  writeln('Ingrese cantidad en litros de pintura blanca: ');
  readln(LitrosNegro);
  LitrosNegro:= (LitrosNegro*BLANCO)/NEGRO;
  writeln('La cantidad de pintura blanca en litros que necesita para formar el color gris mara es: ', LitrosBlanco:4:2); //Cantidad de digitos a mostrar y cantidad de decimales
  readln();
end.

