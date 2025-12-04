program ejercicio15;

uses
    math;

type

TFunTermino = function(i: integer): real;

procedure CalcularSerie(N: integer; var RES: real; F: TFunTermino);
var
  i: byte;
begin
  RES := 0;
  for i := 1 to N do
      RES := RES + F(i);
end;

function termino1(i: integer): real;
begin
  termino1 := 1/(i*i);
end;

funcion termino2(i: integer): real;
begin
  termino2 := 1 / power(2, n-1);
end;

function factorial(n: integer): real;
var
  i: integer;
begin
  factorial := 1;
  for i := 1 to n do
      factorial := factorial*i;
end;

function termino3(i: integer): real
begin
  termino3 := 1/factorial(i);
end;

var
  N, opcion: integer;
  RES: real;


begin
  { Solicitar la cantidad de términos y validar que sea mayor que 0 }
  writeln('Ingrese la cantidad de terminos (N > 0): ');
  readln(N);
  while N <= 0 do
  begin
    writeln('N debe ser mayor que 0. Ingrese nuevamente: ');
    readln(N);
  end;

  { Mostrar el menú y solicitar opción hasta que sea válida }
  repeat
    writeln('Menu de series:');
    writeln('1. RES1 = 1 + 1/4 + 1/9 + ... + 1/(n^2)');
    writeln('2. RES2 = 1 + 1/2 + 1/4 + ... + 1/2^(n-1)');
    writeln('3. RES3 = 1 + 1/2! + 1/3! + ... + 1/n!');
    writeln('Ingrese su opcion (1-3): ');
    readln(opcion);
    if (opcion < 1) or (opcion > 3) then
      writeln('Opcion no valida. Intente de nuevo.')
  until (opcion >= 1) and (opcion <= 3);

  { Seleccionar la función según la opción elegida y calcular la serie }
  case opcion of
    1: CalcularSerie(N, RES, @Termino1);
    2: CalcularSerie(N, RES, @Termino2);
    3: CalcularSerie(N, RES, @Termino3);
  end;

  { Mostrar el resultado }
  writeln('El resultado es: ', RES:0:5);
  readln;
end.


/
