program ej22teoria;

var
  archE, archS: text;     //La casa blanca de la colina fue derribada ayer. --> La casa blanca derribada
  car: char;
  i, ultPal: word;
  pal: string[20];

begin
  ultPal := 0;
  assign(archE, 'entrada.txt');
  reset(archE);
  assign(archS, 'salida.txt');
  rewrite(archS);
  read(archE, car);
  while car <> '.' do
     if car = ' ' then
        read(archE, car)
     else
       begin
         pal := '';
         i := 0;
         while (car <> ' ') and (car <> '.') do
            begin
              pal := pal + car;
              i := i + 1;
              read(archE, car);
            end;
         if i > ultPal then
            begin
              write(archS, pal, ' ');
              ultPal := i;
            end;
       end;
  close(archE);
  close(archS);
  readln();
end.

