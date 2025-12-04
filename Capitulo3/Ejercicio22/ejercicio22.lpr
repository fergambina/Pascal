program ejercicio22;

var
  archE, archS: text;
  car: char;
  palabra, palabraMasVocales, palabraInvertida: string[20];
  contLetras, contVocales, contCapicua, masVocales, i: word;
  esCapicua: boolean;

begin
  masVocales := 0;
  palabraMasVocales := '';
  contCapicua := 0;
  assign(archS, 'salida.txt');
  rewrite(archS);
  assign(archE,'datos.TXT');
  reset(archE);
  car := ' ';
  while car <> '.' do
  begin
    contLetras := 0;
    palabra := '';
    palabraInvertida := '';
    contVocales := 0;
    esCapicua := true;
    read(archE, car);
    while car = ' ' do
       read(archE, car);   //Lee todos los blancos
    while (car <> ' ') and (car <> '.') do  //Como car es distinto de espacio y punto entonces es comiento de palabra
    begin
         palabra := palabra + car;
         contLetras := contLetras + 1;
         case car of
         'a','e','i','o','u': contVocales := contVocales + 1;
         end;
         read(archE, car);
    end; //Fin while interno
    if contVocales > masVocales then
    begin
       masVocales := contVocales;
       palabraMasVocales:= palabra;
    end;
    if contLetras > 4 then
    begin
       for i := contLetras downto 1 do
           palabraInvertida := palabraInvertida + palabra[i];
       write(archS, palabraInvertida, ' ');
    end;
    if contLetras > 1 then
    begin
       for i := 1 to contLetras do
           begin
             if palabra[i] <> palabra[contLetras - i + 1] then
                esCapicua := false
           end;
    end;
    if esCapicua then
       contCapicua := contCapicua + 1;
  end; //Fin while externo
  close(archE);
  close(archS);
  writeln('La palabra con mas vocales es: ', palabraMasVocales);
  writeln('Hay ', contCapicua, ' palabras capicuas');
  readln();
end.

