program campus;

const
  maxElem = 20;

type
  st5 = string[5];
  TVSt5 = array[1..maxElem] of st5;
  TVByte = array[1..maxElem] of byte;

 procedure generarInfo(var VNom: TVSt5; var VApun, VTarea, VForos: TVByte; var N: byte; X: byte);
 var
   arch: text;
   nombre: st5;
   cantSinAcceder: byte;
   car: char;
 begin
   assign(arch, 'datos.txt');
   reset(arch);
   N := 0;
   while not eof (arch) and (N < maxElem) do
   begin
     nombre := '';
     car := ' ';
     {while car <> '.' do
     begin
       read(arch, car);
       if car in ['A'..'Z'] then
          nombre := nombre + car;
     end; }
     repeat
       read(arch, car);
       if car in ['A'..'Z'] then
          nombre := nombre + car;
     until car = '.';
     read(arch, cantSinAcceder);
     if cantSinAcceder <= X then
        begin
          N := N + 1;
          VNom[N] := nombre;
          readln(arch, VApun[N], VTarea[N], VForos[N]);
        end
     else
         readln(arch);
   end;
   close(arch);
 end;

procedure escribirNombres(VNom: TVSt5; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
      write(VNom[i], ' ');
  writeln();
end;

procedure escribirAccesos(VAccesos: TVByte; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
      write(VAccesos[i], ' ');
  writeln();
end;

function totAccesos(VApun, VTareas, VForos: TVByte; i: byte): byte;
begin
  totAccesos := VApun[i] + VTareas[i] + VForos[i];
end;

procedure infoDeAccesos(VNom: TVSt5; VApun, VTareas, VForos: TVByte; N: byte);
var
  i, cantAccesosTotales: byte;
  porcForos: real;
begin
  for i := 1 to N do
      begin
        cantAccesosTotales := totAccesos(VApun, VTareas, VForos, i);
        if cantAccesosTotales > 0 then
           porcForos := (VForos[i] / cantAccesosTotales)* 100
        else
            porcForos := 0;
        writeln(VNom[i], ': ', cantAccesosTotales, ' accesos, Foros: ', porcForos:5:2, '%');
      end;
end;

function promedioDeAccesoAForos(VApun, VTareas, VForos: TVByte; N, E1, E2: byte): real;
var
  i, cantAccesosTotales, contAlumnos, totAccesoForos: byte;
begin
  contAlumnos := 0;
  totAccesoForos := 0;
  for i := 1 to N do
      begin
        cantAccesosTotales := totAccesos(VApun, VTareas, VForos, i);
        if (cantAccesosTotales >= E1) and (cantAccesosTotales <= E2) then
           begin
             contAlumnos := contAlumnos + 1;
             totAccesoForos := totAccesoForos + VForos[i];
           end;
      end;
  if contAlumnos > 0 then
     promedioDeAccesoAForos := totAccesoForos / contAlumnos
  else
      promedioDeAccesoAForos := 0;
end;

function alumnoMasIngresoForoSinApuntes(VNom: TVSt5; VApun, VForos: TVByte; N: byte): st5;
var
  i, mayorAcceso: byte;
  nombreMayorAcceso: st5;
begin
  nombreMayorAcceso := '';
  mayorAcceso := 0;
  for i := 1 to N do
      if (VApun[i] = 0) and (VForos[i] > mayorAcceso) then
         begin
           mayorAcceso := VForos[i];
           nombreMayorAcceso := VNom[i];
         end;
  alumnoMasIngresoForoSinApuntes := nombreMayorAcceso;
end;

  var
    N, X, E1, E2: byte;
    VNom: TVSt5;
    VApun, VTareas, VForos: TVByte;

begin
  repeat
    write('Ingrese cantidad de dias (X): ');
    readln(X);
  until (X > 0);
  writeln();
  generarInfo(VNom, VApun, VTareas, VForos, N, X);
  escribirNombres(VNom,N);
  writeln();
  escribirAccesos(VApun,N);
  escribirAccesos(VTareas,N);
  escribirAccesos(VForos,N);
  writeln();
  infoDeAccesos(VNom, VApun, VTareas, VForos, N);
  writeln();
  repeat
    write('Ingrese un rango de accesos [E1, E2]: ');
    readln(E1, E2);
  until (E1 > 0) and (E2 > 0) and (E2 > E1);
  writeln();
  writeln('E1=', E1, ' E2=', E2, ' --> ', promedioDeAccesoAForos(VApun, VTareas, VForos, N, E1, E2):5:2);
  writeln();
  writeln(alumnoMasIngresoForoSinApuntes(VNom,VApun,VForos,N));
  readln();

end.

