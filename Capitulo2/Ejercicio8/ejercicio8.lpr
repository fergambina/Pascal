program ejercicio8;


const
CUOTA_BASICA_MAYOR_18=1800;
CUOTA_BASICA_13_18=1200;
CUOTA_BASICA_5_12=750;
DEPORTE_ADICIONAL=250;
PILETA=800;
AUMENTO_FECHA=1.05;

var
  edad,cantDeportes: byte;
  tienePileta, pagoTardio: char;
  cuota: real;
  Paga: boolean;

begin
  Paga:=true;
  write('Ingrese edad: ');
  readln(edad);
  write('Cuantos deportes adicionales realiza?: ');
  readln(cantDeportes);
  write('Realiza pileta escuela? (S/N): ');
  readln(tienePileta);
  tienePileta:=upcase(tienePileta);
  if (edad>=5) and (edad<=12) then
     cuota:=CUOTA_BASICA_5_12
  else
    if (edad>12) and (edad<=18) then
       cuota:=CUOTA_BASICA_13_18
    else
      if edad>18 then
         cuota:=CUOTA_BASICA_MAYOR_18
      else
        begin
             writeln('No paga nada.');
             Paga:=false;
        end;

  if Paga then
     begin
       if cantDeportes>0 then
          cuota:=cuota+DEPORTE_ADICIONAL*cantDeportes;
       if tienePileta='S' then
          cuota:=cuota+PILETA;
       write('Abona despues del 15? (S/N): ');
       readln(pagoTardio);
       pagoTardio:=upcase(pagoTardio);
       if pagoTardio='S' then
          cuota:=cuota*AUMENTO_FECHA;
       write('La cuota que debe pagar el socio es de $', cuota:8:2);
     end;

  readln();
end.


//Como la edad la defini de tipo byte si el usuario ingresa un numero negativo se va directamente
//del programa y no tira mensaje de error. Debo validarlo igual y poner el tipo de dato en integer?
//Una estrategia es definir la variable como integer y luego, después de leer el dato, comprobar si la edad es negativa.
//Esto te permite mostrar un mensaje de error o pedir que se ingrese el dato nuevamente.
//Así, mejoras la robustez del programa y haces la validación de datos de manera explícita.
