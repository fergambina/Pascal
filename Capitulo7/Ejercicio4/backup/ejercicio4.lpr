program ejercicio4;

const
  maxPartidos = 19;
  maxEquipos = 20;

type
  st20 = string[20];
  TVChar = array[1..maxPartidos] of char;
  TRegEquipo = record
    nombre: st20;
    cantPartidos: byte;
    VResPartidos: TVChar;  //Guardo el resultado de cada encuentro del equipo.
  end;

  TVTRegEquipo = array[1..maxEquipos] of TRegEquipo;  //Vector registro de cada equipo
  TVWord = array[1..maxEquipos] of Word; //Lo uso para obtener el puntaje obtenido por cada equipo
  TVByte = array[1..maxEquipos] of byte; //Lo uso para guardar la posiciones del/los equipos punteros



  //Es mas eficiente cargar ir cargando el puntaje dentro del registro o ir cargarlo en un vector VPuntaje?
  procedure cargarEquipos(var VEquipos: TVTRegEquipo; var VPuntajes: TVWord; var N: byte);
  var
    arch: text;
    i: byte;
    aux: char;
  begin
    assign(arch, 'equipos.txt');
    reset(arch);
    N := 0;
    while not eof(arch) do
    begin
      N := N + 1;
      VPuntajes[N] := 0;
      readln(arch, VEquipos[N].nombre);
      readln(arch, VEquipos[N].cantPartidos);
      //Guardo los resultados de los encuentros de cada equipo y acumulo su puntaje obtenido en VPuntajes.
      for i := 1 to VEquipos[N].cantPartidos do
      begin
          read(arch, VEquipos[N].VResPartidos[i], aux);
          case VEquipos[N].VResPartidos[i] of
          'G': VPuntajes[N] := VPuntajes[N] + 3;
          'E': VPuntajes[N] := VPuntajes[N] + 1;
          end;
      end;
      readln(arch);
    end;
    close(arch);
  end;

  procedure informarPuntajes(VEquipos: TVTRegEquipo; VPuntajes: TVWord; N: byte);
  var
    i: byte;
  begin
    for i := 1 to N do
        writeln(VEquipos[i].nombre, ': ', VPuntajes[i], ' puntos');
  end;


  //Devueve la posicion donde estan ubicados el/los punteros de la tabla. Para eso uso VPosPunteros donde cantMax es la maxima cantidad de punteros
  procedure informarPosPunteros(VPuntajes: TVWord; N: byte; var VPosPunteros: TVByte; var cantMax: byte);
  var
    i: byte;
    max: word;
  begin
    max := 0;
    for i := 1 to N do
    begin
      if VPuntajes[i] > max then
      begin
        max := VPuntajes[i];
        VPosPunteros[1] := i;   //En la primera posicion del vector asigno la posicion del primer nuevo puntero.
        cantMax := 1            //Inicializo el vecotr VPosPunteros ya que encontre un nuevo puntero.
      end
      else
          if VPuntajes[i] = max then    //Si encuntro uno igual guardo la posicion en la siguiente pos del vector VPosPunteros.
          begin
            cantMax := cantMax + 1;
            VPosPunteros[cantMax] := i;
          end;
    end;
  end;


  function obtenerPorcInvictosSobreTotalClubes(VEquipos: TVTRegEquipo; N: byte): real;
  var
    i, j, contEquipos: byte;
  begin
    if N > 0 then
    begin
      contEquipos := 0;
      for i := 1 to N do
      begin
        j := 1;
        while (j <= VEquipos[i].cantPartidos) and (VEquipos[i].VResPartidos[j] <> 'P') do
              j := j + 1;
        if (j > VEquipos[i].cantPartidos) then
           contEquipos := contEquipos + 1;
      end;
      obtenerPorcInvictosSobreTotalClubes := (contEquipos / N) * 100
    end
    else
     obtenerPorcInvictosSobreTotalClubes := 0;
  end;


var
  VEquipos: TVTRegEquipo;
  N, cantMax, i: byte;
  VPuntajes: TVWord;
  VPosPunteros: TVByte;

begin
  cargarEquipos(VEquipos, VPuntajes, N);
  informarPuntajes(Vequipos, VPuntajes, N);
  writeln;
  informarPosPunteros(VPuntajes, N, VPosPunteros, cantMax);
  writeln('=== PUNTEROS ===');
  for i := 1 to cantMax do
      writeln(VEquipos[VPosPunteros[i]].nombre);
  writeln;
  writeln('===> Porcentaje de invictos sobre total de clubes: ', obtenerPorcInvictosSobreTotalClubes(VEquipos, N):5:2);
  readln();
end.

