program ejercicio6;

function generarAleatorio(A,B: integer): integer;
begin
  generarAleatorio := random(B-A+1) + A;
end;

var
  A,B: integer;

begin
  randomize;
  repeat
    write('Ingrese un rango [A,B] con A < B: ');
    readln(A,B);
    if A >= B then
        writeln('Error: A debe ser menor que B. Intente nuevamente.');
  until A < B;
  writeln('El numero aleatorio generado en el rango [',A,',',B,'] es: ', generarAleatorio(A,B));
  readln();
end.

