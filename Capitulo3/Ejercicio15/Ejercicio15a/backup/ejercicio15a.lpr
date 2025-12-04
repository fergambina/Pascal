program ejercicio15a;

var
  arch: text;
  car1, car2, letra: char;
  contPal: byte;

begin
  contPal := 0;
  assign(arch, 'secuencia.txt');
  reset(arch);
  write('Ingrese una letra: ');
  readln(letra);
  car1 := ' ';
  while car1 <> '.' do
  begin
    read(arch,car2);
    if (car1 = ' ') or (car) and (car2 = letra) then
       contPal := contPal + 1;
    car1 := car2;
  end;
  close(arch);
  writeln('Cantidad de palabras que comienzan con la letra ', letra, ': ', contPal);
  readln();


end.

