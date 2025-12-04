program ejercicio12;

const
  maxElem = 100;

type
  st20 = string[20];
  TVSt20 = array[1..maxElem] of st20;
  TVReal = array[1..maxElem] of real;
  TVChar = array[1..maxElem] of char;

procedure generarClaves(var VClave: TVSt20; var VProm: TVReal; var VCar: TVChar; var N: byte);
var
  arch: text;
  contra: st20;
  num1, num2, num3: integer;
  car: char;
  prom: real;
  contCarInvalidos: byte;
begin
  assign(arch,'datos.txt');
  reset(arch);
  N := 0;
  while not eof(arch) do
  begin
    contra := '';
    contCarInvalidos := 0;
    read(arch, car);
    while car = ' ' do
          read(arch, car);
    while car <> ' ' do
    begin
      case car of
      'A'..'Z', 'a'..'z','0'..'9': contra := contra + car;
      else
        contCarInvalidos := contCarInvalidos + 1;
      end;
      read(arch, car);
    end;
    read(arch, num1, num2, num3);
    prom := (num1 + num2 + num3) / 3;
    while (car = ' ') do
          read(arch, car);
    readln(arch);
    if (contCarInvalidos <= 3) and (contra[length(contra)] <> car) then
    begin
      N := N + 1;
      VClave[N] := contra;
      VProm[N] := prom;
      VCar[N] := car;
    end;
  end;
  close(arch);
end;

procedure escribirClaves(VClaves: TVSt20; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
      writeln('Clave ', i, ' : ', VClaves[i]);
end;

procedure escribirVectorProm(VProm: TVReal; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
      write(VProm[i]:8:2, ' ');
  writeln();
end;

procedure escribirVectorChar(VChar: TVChar; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
      write(VChar[i], ' ');
  writeln();
end;

function estaLetra(VCar: TVChar; N: byte; letra: char): boolean;
var
  i: byte;
begin
  i := 1;
  while (i < N) and (VCar[i] <> letra) do
        i := i + 1;
  estaLetra := VCar[i] = letra;
end;

function claveMaxPromSegunLetra(VClave: TVSt20; VProm: TVReal; VCar: TVChar; N: byte; letra: char): st20;
var
  i: byte;
  esta: boolean;
  claveMaxProm: st20;
  maxProm: real;
begin
  maxProm := 0;
  esta := estaLetra(VCar,N,letra);
  if esta then
       for i := 1 to N do
          if VCar[i] = letra then
             if VProm[i] > maxProm then
             begin
               claveMaxProm := VClave[i];
               maxProm := VProm[i];
             end
  else
      claveMaxPromSegunLetra := 'No existe clave.';   //porque me devuelve cualquier cosa en consola?.
  claveMaxPromSegunLetra := claveMaxProm;
end;

function buscarClave(VClave: TVSt20; N: byte; clave: st20): byte;
var
  i: byte;
begin
  i := 1;
  while (i <= N) and (VClave[i] <> clave) do   //Busco mientras no se termine el vector y mientras no lo encuentre.
        i := i + 1;
  if (i <= N) then
     buscarClave := i
  else
    buscarClave := 0;
end;

procedure infoDeClave(VClave: TVSt20; VProm: TVReal; VCar: TVChar; N: byte; clave: st20);
var
  posClave: byte;
begin
  posClave := buscarClave(VClave,N, clave);
  if posClave <> 0 then
     begin
       writeln('El promedio asociado a la clave ', VClave[posClave] ,' es ', VProm[posClave]:5:2);
       writeln('La letra asociada a la clave ', VClave[posClave], ' es ', VCar[posClave]);
     end
  else
      writeln('No existe dicha clave.');
end;

var
  claves: TVSt20;
  prom: TVReal;
  car: TVChar;
  N: byte;
  letra: char;
  clave: st20;


begin
  generarClaves(claves,prom,car,N);
  writeln('----Contrasenas----');
  escribirClaves(claves,N);
  writeln('----Promedio----');
  escribirVectorProm(prom,N);
  writeln('----Caracter----');
  escribirVectorChar(car,N);
  writeln();
  repeat
    write('Ingrese una letra: ');
    readln(letra);
    letra := upcase(letra);
  until (letra >= 'A') and (letra <= 'Z');
  writeln('Para la letra ingresasa ', letra, ' la clave de maximo promedio es ', claveMaxPromSegunLetra(claves,prom,car,N,letra));
  writeln(' ');
  write('Ingrese una clave: ');
  readln(clave);
  infoDeClave(claves,prom,car,N,clave);
  readln();


end.




{procedure generarClave(var VClave: TVSt20; var VProm: TVWord; var VCar: TVChar; var N: byte);
var
  arch: text;
  car: char;
  suma: word;
begin
  assign(arch, 'datos.txt');
  reset(arch);
  N := 0;
  while not eof(arch) do
  begin
    contCaracInvalidos := 0;
    suma := 0;
    read(arch, car);
    while car = ' ' do
          read(arch, car);
    if car <> ' ' then   //es comienzo de clave
       begin
         N := N + 1;
         if (car in ['a'..'z']) or (car in ['A'..'Z']) or (car in ['0'..9]) then
            VPal[N] := car
         else
             contCaracInvalidos := contCaracInvalidos + 1;
         while (car <> ' ') and (contCaracInvalidos < 3) do
         begin
           read(arch,car);
           caracActual := car;
           if (car in ['a'..'z']) or (car in ['A'..'Z']) or (car in ['0'..9]) then
            VPal[N] := VPal[N] + car
           else
               if car <> ' '  then
                  contCaracInvalidos := contCaracInvalidos + 1
           if car = ' ' then
              ultimoCaracter := caracAnterior;
           caracAnterior := caracActual;
         end; //Fin del while interno.
       ultLetra := caracAnterior;
       end; // Fin de clave.
    if (contCaracInvalidos >= 3) then  //Se invalida la clave
       begin
         N := N - 1;
         readln(arch);
       end
    else
        begin
         for i := 1 to 3 do
         begin
          read(arch, num);
          suma := suma + num;
         end;
         VProm[N] := suma / 3;
         while car = ' ' do
               read(arch, car);
         if car = ultLetra then
            begin
              N := N - 1;
              readln(arch);
            end
         else
         begin
             VCar[N] := car;
             readln(arch);
         end;
        end;
  end;
  close(arch);
end;}


