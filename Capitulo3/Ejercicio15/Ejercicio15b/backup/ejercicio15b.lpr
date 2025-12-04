program ejercicio15b;

var
  arch: text;
  car1, car2, letra: char;
  contPal: byte;
  tieneLetra: boolean;

begin
  assign(arch,'secuencia.txt');
  reset(arch);
  write('Ingrese una letra: ');
  readln(letra);
  contPal := 0;
  car1 := ' ';
  tieneLetra := false;
  while car1 <> '.' do
  begin
    read(arch,car2);
    if (car2 <> ' ') and (car2 <> '.') then
       if car2 = letra then
          tieneLetra := true;
    if (car2 = ' ') or (car2 = '.') then
       begin
         if tieneLetra then
            contPal := contPal + 1;
         tieneLetra := false;
       end;
    car1 := car2;
  end;
  close(arch);
  writeln('La cantidad de palabras que contienen la letra ', letra, ' es ', contPal);
  readln();

end.

