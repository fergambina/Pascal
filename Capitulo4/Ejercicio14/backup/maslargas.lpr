{ Dado un archivo de texto que contiene palabras separadas por uno o más blancos
terminando con un punto. Se pide leerlo e informar  la/s palabra/s más larga/s y su longitud
Ejemplo:
www    dd    aaa     tttt  fff       ssss     dddd.

Escribe:
 estas son las palabras mas largas
 tttt   ssss  dddd
 tienen   4  caracteres
}

program maslargas;

type
  st20 = string[20];

procedure evalua(var todas: string; var max, contMasLargas: byte);
var
  arch: text;
  car: char;
  pal: st20;
  i: byte;
begin
  assign(arch,'texto.txt');
  reset(arch);
  max := 0;
  car := ' ';
  while not eof(arch) do
    begin
      read(arch, car);
      while car = ' ' then
         read(arch, car);
      pal := '';
      i := 0;
      while (car <> '.') do
        begin
          i := i + 1;
          pal := pal + car;
          read(arch, car);
        end;
      if i > max then
        begin
          todas := pal;
          max := i;
          contMasLargas := 1;
        end
      else
          if i = max then
             begin
                 contMasLargas := contMasLargas + 1;
                 todas := todas + ' ' + pal;
             end;
      readln(arch);
    end; //Fin del while
  close(arch);
end;

var
  todas: string;
  max, contMasLargas: byte;


begin
  Evalua(todas,max,contMasLargas);
  writeln('Estas son las palabras mas largas: ');
  writeln(todas);
  writeln('Tienen ', max, ' caracteres y son ', contMasLargas, ' palabras' );
  readln();
end.

