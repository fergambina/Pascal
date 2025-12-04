program ej21teoria;

var
  arch: text;
  matricula, maxMatricula: word;
  apelNon: string[20];
  promedio, max: real;
  car: char;

begin
  assign(arch,'datos.txt');
  reset(arch);
  maxMatricula := 0;
  max := 0;
  while not eof(arch) do
  begin
    read(arch, matricula);
    read(arch, car);
    while car = ' ' do
       read(arch, car);
    apelNom := '';
    while car <> ' ' then
       begin
            apelNom := apelNom + car;
            read(arch, car);
       end;
    read(arch, promedio);
    if promedio > 8 then
       write(apelNom, ' ');
    if promedio > max then
       begin
         maxMatricula := matricula;
         max := promedio;
       end;
    readln(arch);
  end;
  close(arch);
  writeln(maxMatricula, ' Es la matricula con mayor promedio.');
  readln();
end.

