program ejercicio5;

function calcularDeterminante(a1,b2,a2,b1: integer): integer;
begin
  calcularDeterminante := a1*b2 - a2*b1;
end;

var
  a1, a2, b1, b2, c1, c2, determinantePrincipal, determinanteX, determinanteY: integer;

begin
  write('Ingrese los terminos a,b,c de la primer ecuacion de la forma (a1x + b1y = c1): ');
  readln(a1,b1,c1);
  write('Ingrese los terminos a,b,c de la primer ecuacion de la forma (a2x + b2y = c2): ');
  readln(a2,b2,c2);
  determinantePrincipal := calcularDeterminante(a1,b2,a2,b1);
  if determinantePrincipal <> 0 then
     begin
       determinanteX := calcularDeterminante(c1,b2,c2,b1);
       determinanteY := calcularDeterminante(a1,c2,a2,c1);
       writeln('X: ', determinanteX/determinantePrincipal:8:0);
       writeln('Y: ', determinanteY/determinantePrincipal:8:0);
     end
  else
      write('El sistema NO es compatible determinado.');
  readln();
end.

