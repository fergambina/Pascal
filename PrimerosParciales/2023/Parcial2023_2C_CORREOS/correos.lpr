program correos;

const
  maxElem = 100;

type
  st30 = string[30];
  TVSt30 = array[1..maxElem] of st30;

procedure cargarUsuarios(var VUser: TVSt30; var N: byte);
var
  arch: text;
  car: char;
  user: st30;
  tienePunto, caracterNoValido: boolean;
begin
  assign(arch, 'correos.txt');
  reset(arch);
  N := 0;
  read(arch, car);
  while car <> ':' do
  begin
    user := '';
    tienePunto := false;
    caracterNoValido := false;
    while car <> '@' do      //Armo el user.
    begin
      if (car in ['a'..'z']) or (car in ['0'..'9']) then
         user := user + car
      else
          caracterNoValido := true;
      read(arch, car);
    end;
    read(arch, car);
    if caracterNoValido then
    begin
      while (car <> ';') and (car <> ':') do
            read(arch, car)
    end
    else
    begin
      while (car <> ';') and (car <> ':') do
      begin
        read(arch, car);
        if car = '.' then
          tienePunto := true;
      end;
      if tienePunto and (length(user) > 0) then
      begin
        N := N + 1;
        VUser[N] := user;
      end;
    end;
    if car <> ':' then
       read(arch, car);
  end;
  close(arch);
end;

procedure mostrarUsers(VUser: TVSt30; N: byte);
var
  i: byte;
begin
  for i :=1 to N do
      write(VUser[i], ' ');
  writeln();
end;

function cantUser(VUser: TVSt30; N, cantCarac: byte): byte;
var
  i, cont: byte;
begin
  cont := 0;
  for i := 1 to N do
  begin
    if length(VUser[i]) = cantCarac then
       cont := cont + 1;
  end;
  cantUser := cont;
end;

function longitudMasFrecuente(VUser: TVSt10; N: byte): byte;
var
  i: byte;
begin
  i := 1;
  longMax := lenght(VUser[i]);
  for i := 2 to N do
  begin
    if lenght(VUser[i]) > longMax then
       longMax := lenght(VUser[i]);
  end;
end;

var
  VUser: TVSt30;
  N, cantCarac: byte;

begin
  cargarUsuarios(VUser, N);
  Writeln('>> Debug: N = ', N);
  mostrarUsers(VUser, N);
  repeat
    write('Ingrese cantidad de caracteres [1 a 30 caracteres] : ');
    readln(cantCarac);
  until (cantCarac > 0) and (cantCarac <= 30);
  writeln('Cantidad de usuarios con ', cantCarac, ' caracteres: ', cantUser(VUser, N, CantCarac));
  readln();
end.

