program ej15teoria;

var
  arch: text;
  car1, car2: char;
  contMa: word;

begin
  contMa := 0;
  assign(arch, 'datos.txt');
  reset(arch);
  read(arch, car1);
  while car1 <> '.' do
  begin
    read(arch, car2);
    if (car1 = 'm') and (car2 ='a') then
       contMa := contMa + 1;
    car1 := car2;
  end;
  close(arch);
  writeln('El total de ma es ', contMa);
  readln();
end.

