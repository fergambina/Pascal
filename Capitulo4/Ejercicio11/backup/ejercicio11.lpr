program ejercicio11;

function calculoEjeSimetria(a, b: real): real;
begin
     calculoEjeSimetria := -b/(2*a);
end;

function calculoValorFuncion(a, b, c, x: real): real;
begin
     calculoValorFuncion := a*x*x + b*x + c;
end;

procedure informarMaximoMinimo(a,b,c,x: real);
begin
     if a > 0 then
        writeln('La parabola tiene un minimo en ',calculoValorFuncion(a,b,c,x):8:2)
     else
       writeln('La parabola tiene un maximo ', calculoValorFuncion(a,b,c,x):8:2);
end;

procedure informarAbertura(a: real);
begin
     if a > 0 then
        writeln('La parabola es abierta hacia arriba')
     else
       writeln('La parabola es abierta hacia abajo');
end;

function calcularDiscriminante(a,b,c: real): real;
begin
     calcularDiscriminante := b*b - 4*a*c;
end;

procedure informarRaices(a,b,discriminante: real);
begin
     if discriminante > 0 then
        writeln('Las raices son: ', (-b+sqrt(discriminante))/(2*a):8:2, ' ',  (-b-sqrt(discriminante))/(2*a):8:2)
     else
       if discriminante = 0 then
          writeln('La unica raiz es (doble)', (-b/2*a):8:2)
       else
           writeln('No existen raices reales');

end;

procedure informarImagen(a,b,c: real; cantX: byte);
var
  i: byte;
  x: real;
begin
     for i := 1 to cantX do
     begin
       writeln('Ingrese un numero: ');
       readln(x);
       writeln('f(',x,') = ',  calculoValorFuncion(a,b,c,x):8:2);
     end;

end;


var
  a, b, c, ejeSimetria, discriminante: real;
  op: char;
  cantX: byte;

begin
  write('Ingrese los terminos a,b,c de la ecuacion (y=ax^2+bx+c): ');
  readln(a,b,c);
  if a <> 0 then
  begin
    repeat
    writeln('--------------- Menu---------------');
    writeln('A - Calcular eje de simetria x1 y si presenta un maximo o un minimo en f(x1) ');
    writeln('B - Informar hacia donde es abierta la parabola ');
    writeln('C - Calcular y mostrar las raices ');
    writeln('D - Calcular la imagen de varios valores de X ');
    writeln('F - Finalizar');
    readln(op);
    op := upcase(op);
    case op of
      'A':
        begin
          ejeSimetria := calculoEjeSimetria(a,b);
          writeln('Eje de simetria x1 = ', ejeSimetria:8:2);
          writeln('f(x1) = ', calculoValorFuncion(a,b,c,ejeSimetria):8:2);
          informarMaximoMinimo(a,b,c,ejeSimetria);
        end;
      'B':
           informarAbertura(a);
      'C':
        begin
          discriminante := calcularDiscriminante(a,b,c);
          informarRaices(a,b,discriminante);
        end;
      'D':
        begin
          repeat
            writeln('Ingrese cantidad de valores de X para calcular la imagen: ');
            readln(cantX);
          until cantX > 0;
          informarImagen(a,b,c,cantX);
        end
      else
        writeln('Opcion incorrecta. Intentelo nuevamente.');
   end;
   until op = 'F';
  end
  else
      writeln('No es una parabola.');
  readln();
end.

