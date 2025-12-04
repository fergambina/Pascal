program Ejercicio9;


procedure sumaFraccion(n1,d1,n2,d2: integer);
var
  numerador, denominador: integer;
begin
  numerador := n1*d2 + n2*d1;
  denominador := d1*d2;
  writeln('La suma como fraccion es: ', numerador,'/', denominador);
end;

procedure productoFraccion(n1,d1,n2,d2: integer);
var
  numerador, denominador: integer;
begin
  numerador := n1*n2;
  denominador := d1*d2;
  writeln('El producto como fraccion es: ', numerador,'/', denominador);
end;

var
  arch: text;
  n1, d1, n2, d2: integer;

begin
  assign(arch,'datos.txt');
  reset(arch);
  while not eof (arch) do
  begin
    readln(arch,n1,d1,n2,d2);
    sumaFraccion(n1,d1,n2,d2);
    productoFraccion(n1,d1,n2,d2);
  end;
  close(arch);
  readln();
end.

