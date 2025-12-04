program ej17teoria;

var
  arch: text;               //cuenta las palabras detectando el fin de palabra
  car1, car2: char;
  contPal: word;

begin
  contPal := 0;
  assign(arch, 'datos.txt');
  reset(arch);
  read(arch, car1);
  while car1 <> '.' do
  begin
    read(arch, car2);
    if (car1 <> ' ') and ((car2 = ' ') or (car2 = '.')) then
       contPal := contPal + 1;
    car1 := car2;
  end;
  close(arch);
  writeln('El total de palabras es: ', contPal);
  readln();
end.

