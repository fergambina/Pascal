program ejercicio1;

function potencia(X, n: integer): real;
begin
  if n > 0 then
     potencia := X * potencia(X, n - 1)
  else
    if n < 0 then
       potencia := 1 / potencia(X, -n)
    else
        potencia := 1;
end;

var
  X, n: integer;

begin
  writeln('=== Calculo de X^n ===');
  write('Ingrese X: ');
  readln(X);
  write('Ingrese n: ');
  readln(n);
  writeln(potencia(X, n):5:2);
  readln();
end.

