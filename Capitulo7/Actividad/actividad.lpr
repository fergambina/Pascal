program actividad;

const
  maxElem = 50;

type
  st20 = string[20];
  TRegP = record
    nombre: st20;
    edad: byte;
    peso, altura: real;
  end;
  TV = array[1..maxElem] of TRegP;

  procedure leerVector(var V: TV; var N: byte);
  var
    res: char;
  begin
    N := 0;
    repeat
      write('Íngresa datos (S/N): ');
      readln(res);
      res := upcase(res);
    until (res = 'S') or (res = 'N');
    while (res = 'S') and (N < maxElem) do
    begin
      N := N + 1;
      with V[N] do
      begin
        write('Ingrese nombre: ');
        readln(nombre);
        write('Ingrese edad: ');
        readln(edad);
        write('Ingrese peso: ');
        readln(peso);
        write('Ingrese altura: ');
        readln(altura);
      end;
      repeat
        write('Íngresa datos (S/N): ');
        readln(res);
        res := upcase(res);
      until (res = 'S') or (res = 'N');
    end;
  end;

  procedure consulta(V: TV; N: byte; nom: st20; var peso: real);
  var
    j: byte;
  begin
    j := 1;
    while (j <= N) and (V[j].nombre <> nom) do
          j := j + 1;
    if (j <= N) then
       peso := V[j].peso
    else
      peso := 0;
  end;


  //Hacer esta funcion sin la variable auxilidad edadPerMasJoven.
  function obtenerPosPersonaMasJoven(V: TV; N: byte): byte;
  var
    posPerMasJoven, i, edadPerMasJoven: byte;
  begin
    posPerMasJoven := 1;
    edadPerMasJoven := V[posPerMasJoven].edad;
    for i := 2 to N do
      if V[i].edad < edadPerMasJoven then
      begin
        edadPerMasJoven := V[i].edad;
        posPerMasJoven := i;
      end;
    obtenerPosPersonaMasJoven := posPerMasJoven;
  end;

  function obtenerPromAltura(V: TV; N: byte): real;
  var
    i: byte;
    sum: real;
  begin
    sum := 0;
    for i := 1 to N do
      sum := sum + V[i].altura;
    if N > 0 then
       obtenerPromAltura := sum / N
    else
      obtenerPromAltura := 0;
  end;

  procedure obtenerPersIMCNormal(V: TV; N: byte; var VPersIMCNormal: TV; var K: byte);
  var
    IMC: real;         //Debo definir un tipo registro solo con las variables nombre y edad o puedo usar el que tenia solo que no cargo los demas campos?
    i: byte;
  begin
     K := 0;
     for i := 1 to N do
     begin
       IMC := V[i].peso / (V[i].altura * V[i].altura);
       if (18.5 <= IMC) and (IMC < 25) then
       begin
         K := K + 1;
         VPersIMCNormal[K].nombre := V[i].nombre;
         VPersIMCNormal[K].edad := V[i].edad;
       end;
     end;
  end;

var
  VPersonas, VPersIMCNormal: TV;
  N, K, i: byte;
  peso: real;
  nom: st20;

begin
  leerVector(VPersonas, N);
  writeln;
  write('Ingrese nombre: ');
  readln(nom);
  consulta(VPersonas, N, nom, peso);
  writeln('Peso de la persona ', nom, ' : ', peso:5:2);
  writeln('Edad de la persona mas joven: ', VPersonas[obtenerPosPersonaMasJoven(VPersonas, N)].edad);
  writeln('Promedio de altura: ', obtenerPromAltura(VPersonas, N):5:2);
  writeln;
  obtenerPersIMCNormal(VPersonas, N, VPersIMCNormal, K);
  writeln('Personas con IMC normal:');
  for i := 1 to K do
    writeln(VPersIMCNormal[i].nombre, ' (Edad: ', VPersIMCNormal[i].edad, ')');
  readln();
end.

