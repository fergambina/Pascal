{
Los dos primeros términos de la sucesión de Fibonacci  valen 1, y los demás se hallan sumando los
dos anteriores: 1, 1, 2, 3, 5, 8,13, 21…
Desarrolle un programa que lea N cotas enteras positivas, y para cada una de ellas genere y muestre los
términos de la sucesión hasta superar la cota dada.
}


program Ejercicio12;

procedure generarFibonacci(cota: word);
var
  a, b, siguiente: word;
begin
  a := 1;
  b := 1;
  siguiente := a + b;
  write(a, ' ', b);
  while siguiente <= cota do
  begin
    write(' ', siguiente);
    a := b;
    b := siguiente;
    siguiente := a + b;
  end;
  writeln();
end;

var
  cantCotas, i: byte;
  cota: word;

begin
  repeat
    writeln('Ingrese cantidad de cotas: ');
    readln(cantCotas);
  until cantCotas > 0;
  for i := 1 to cantCotas do
  begin
    repeat
      writeln('Ingrese cota: ');
      readln(cota);
    until cota > 0;
    generarFibonacci(cota);
  end;
  readln();
end.

