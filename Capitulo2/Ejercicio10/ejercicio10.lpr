program ejercicio10;

const
  COSTO_BASICO=1350;
  PELICULAS=200;
  DEPORTES=270;
  INTERNET_6MB=800;
  INTERNET_10MB=960;
  GRABAR_PROGRAMAS=150;
  BONIFICACION=0.25;

var
  opPeliculas, opDeportes, opInternet, opGrabarProgramas: char;
  velInternet: byte;
  costo: real;
  ambosServicios: boolean;

begin
  ambosServicios:=false;
  write('Quiere contratar el paquete de peliculas? (S/N): ');
  readln(opPeliculas);
  opPeliculas:=upcase(opPeliculas);
  write('Quiere contratar el paquete de deportes? (S/N): ');
  readln(opDeportes);
  opDeportes:=upcase(opDeportes);
  write('Quiere contratar el servicio de internet? (S/N): ');
  readln(opInternet);
  opInternet:=upcase(opInternet);
  write('Quiere tener la opcion de grabar programas? (S/N): ');
  readln(opGrabarProgramas);
  opGrabarProgramas:=upcase(opGrabarProgramas);
  costo:=COSTO_BASICO;
  if opPeliculas='S' then
     costo:= costo+PELICULAS;
  if opDeportes='S' then
     costo:=costo+DEPORTES;
  if opGrabarProgramas='S' then
     costo:=costo+GRABAR_PROGRAMAS;
  if opInternet='S' then
     begin
       write('¿Qué velocidad de internet desea contratar? (1: 6MB / 2: 10MB + WIFI): ');
       readln(velInternet);
       if velInternet=1 then
          costo:=costo+INTERNET_6MB
       else
         if velInternet=2 then
            costo:=costo+INTERNET_10MB
         else
           begin
             writeln('Opcion no valida. No se contratara internet.');
             opInternet:='N';
           end;
       if (opPeliculas='S') or (opDeportes='S') or (opGrabarProgramas='S') then
          costo:=costo-costo*BONIFICACION;
     end;
  write('El cliente debe pagar $', costo:8:2);
  readln();

end.

