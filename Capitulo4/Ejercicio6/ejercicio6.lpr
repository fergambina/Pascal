program ejercicio6;

function generarAleatorio(A,B: integer): integer;
begin
  generarAleatorio := random(B-A+1) + A;
end;

var
  A,B: integer;

begin
  randomize;        // IMPORTANTE: Randomize debe ejecutarse solo una vez al inicio del programa.
// No debe ir dentro de la función que genera números aleatorios porque si se llama muchas veces rápidamente,
// puede reiniciar el generador con la misma semilla (basada en el reloj del sistema),
// lo que genera números repetidos o poco aleatorios.
  repeat
    write('Ingrese un rango [A,B] con A < B: ');
    readln(A,B);
    if A >= B then
        writeln('Error: A debe ser menor que B. Intente nuevamente.');
  until A < B;
  writeln('El numero aleatorio generado en el rango [',A,',',B,'] es: ', generarAleatorio(A,B));
  readln();
end.

