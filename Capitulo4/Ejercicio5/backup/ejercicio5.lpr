program ejercicio5;

function calcularDeterminante(a1,b2,a2,b1: integer): integer;
begin
  calcularDeterminante := a1*b2 - a2*b1;
end;

var
  a, b, c, d, e, f, determinantePrincipal, determinanteX, determinanteY: integer;

begin
  write('Ingrese los terminos a,b,c de la primer ecuacion de la forma (a1x + b1y = c1): ');
  readln(a,b,c);
  write('Ingrese los terminos a,b,c de la primer ecuacion de la forma (a2x + b2y = c2): ');
  readln(d,e,f);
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

