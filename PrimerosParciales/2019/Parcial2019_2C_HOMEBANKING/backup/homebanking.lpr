program homebanking;

const
  maxElem = 20;

type
  st20 = string[20];
  st3 = string[3];
  TVSt3 = array[1..maxElem] of st3;
  TVSt20 = array[1..maxElem] of st20;
  TVWord = array[1..maxElem] of word;

procedure cargarUsuarios(var VUsuarios: TVSt20; var VUbicacionA: TVSt3; var VTiempoConexion: TVWord; var N: byte);
var
  arch: text;
  car, aux, i: char;
begin
  assign(arch, 'homebanking.txt');
  reset(arch);
  N := 0;
  while not eof(arch) do
  begin
    N := N + 1;
    VUsuarios[N] := '';
    read(arch, car);
    while car <> ' ' do
    begin
      if car in ['0'..'9'] then
      begin
        aux := car;
        for i := '1' to aux do
        begin
          read(arch, car);
          VUsuarios[N] := VUsuarios[N] + car;
        end;
      end
      else
          read(arch, car);
    end;
    VUbicacionA[N] := '';
    for i := '1' to '3' do
    begin
      read(arch, car);
      VUbicacionA[N] := VUbicacionA[N] + car;
    end;
    while car <> ' ' do
          read(arch, car);
    read(arch, VTiempoConexion[N]);
    readln(arch);
  end;
  close(arch);
end;

procedure mostrarUsuarios(VUsuarios: TVSt20; VUbicacionA: TVSt3; VTiempoConexion: TVWord; N: byte);
var
  i: byte;
begin
  writeln('USUARIO              UBICACION     TIEMPO CONEXION');
  writeln('---------------------------------------------------');
  for i := 1 to N do
    writeln(VUsuarios[i]:20, VUbicacionA[i]:12, VTiempoConexion[i]:17);
end;

function buscaUsuario(VUsuarios: TVSt20; N: byte; user: st20): byte;
var
  i: byte;
begin
  i := 1;
  while (i <= N) and (VUsuarios[i] <> user) do
        i := i + 1;
  if (i <= N) then
     buscaUsuario := i
  else
    buscaUsuario := 0;
end;

function tiempoPromAccesosInter(VUbicacion: TVSt3; VTiempoConexion: TVWord; N: byte): real;
var
  i, cont: byte;
  sumaTiempos: word;
begin
  cont := 0;
  sumaTiempos := 0;
  for i := 1 to N do
  begin
    if (VUbicacion[i] <> '192') and (VUbicacion[i] <> '276') and (VUbicacion[i] <> '381') then
       begin
         cont := cont + 1;
         sumaTiempos := sumaTiempos + VTiempoConexion[i]
       end;
  end;
  if cont > 0 then
     tiempoPromAccesosInter := sumaTiempos / cont
  else
    tiempoPromAccesosInter := 0;
end;

function userMayorTiempoConexionRedInterna(VUsuarios: TVSt20; VUbicacionA: TVSt3; VTiempoConexion: TVWord; N: byte): st20;
var
  i: byte;
  tiempoMayor: word;
  userTiempoMayor: st20;
begin
  tiempoMayor := 0;
  userTiempoMayor := '***';
  for i := 1 to N do
  begin
    if (VUbicacionA[i] = '192') and (VTiempoConexion[i] > tiempoMayor) then
    begin
      tiempoMayor := VTiempoConexion[i];
      userTiempoMayor := VUsuarios[i];
    end;
  end;
  userMayorTiempoConexionRedInterna := userTiempoMayor;
end;

var
  VUsuarios: TVSt20;
  VUbicacionA: TVSt3;
  VTiempoConexion: TVWord;
  user: st20;
  N, posUser: byte;

begin
  cargarUsuarios(VUsuarios, VUbicacionA, VTiempoConexion, N);
  mostrarUsuarios(VUsuarios, VUbicacionA, VTiempoConexion, N);
  write('Ingrese usuario: ');
  readln(user);
  posUser := buscaUsuario(VUsuarios, N, user);
  if posUser = 0 then
     writeln('No existe el user ingresado')
  else
    writeln('El tiempo de acceso para el user ', VUsuarios[posUser], ' es ', VTiempoConexion[posUser]);
  writeln('Tiempo promedio de accesos internaciones que se realizaron: ', tiempoPromAccesosInter(VUbicacionA ,VTiempoConexion, N):5:2);
  writeln('Usuario con mayor tiempo de conexion en la red interna: ', userMayorTiempoConexionRedInterna(VUsuarios, VUbicacionA,VTiempoConexion, N)]);
  readln();
end.

