program ej23teoria;

var
  archE, archS: text;
  car1, car2, c: char;

begin
  assign(archE,'origen.txt');
  reset(archE);
  assign(archS, 'destino.txt');
  reset(archS);
  read(archE, car1);
  while car1 <> '.' do
  begin
    read(archE, car2);
    if (car1 in ['0'..'9']) and (car2 in ['a'..'z']) then
       begin
         for c := '1' to car1 do
             write(archS, car2);
         read(archE, car2);
       end
    else
        write(archS, car1);
    car1 := car2;
  end;
  close(archE);
  close(archS);
  reset(archS);
  while not eof(archS) do
  begin
    read(archS,car1);
    write(car1);
  end;
  close(archS);
  readln();
end.

