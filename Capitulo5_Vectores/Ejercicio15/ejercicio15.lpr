{Una planta de silos registra el ingreso de camiones de sus clientes con cereal, por cada uno se
tiene:
• Cliente
• Patente del camión
• Tipo de cereal ( 1-trigo, 2-girasol, 3-soja, 4-maiz )
• Toneladas
Se pide que lea los datos desde un archivo y mediante un menú de opciones iterativo calcule e informe:
a) Porcentaje de toneladas de cada cereal respecto del total.
b) Dada una patente, si es que existe, decir qué tipo de cereal transporta, las toneladas y a qué cliente
pertenece.
c) Generar un arreglo con los clientes que transportaron más de X toneladas, ordenado
alfabéticamente. }


program ejercicio15;

uses
crt;

const
  maxElem = 100;    //Maxima cantidad de camiones

type
  st4 = string[4];    //Clientes
  st7 = string[7];    //Patentes
  TVSt4 = array[1..maxElem] of st4;   //Vector Clientes
  TVSt7 = array[1..maxElem] of st7;     //Vector Patentes
  TVByte = array[1..maxElem] of byte;   //Vector TipoCereal
  TVReal = array[1..maxElem] of real;   //Vector Toneladas


 procedure generarIngresoCamiones(var VClientes: TVSt4; var VPatentes: TVSt7; var VTipoCereal: TVByte; var VToneladas: TVReal; var N: byte);
 var
   arch: text;
 begin
   assign(arch, 'datos.txt');
   reset(arch);
   N := 0;
   while not eof(arch) do
   begin
     N := N + 1;
     readln(arch, VClientes[N]);
     readln(arch, VPatentes[N]);
     readln(arch, VTipoCereal[N]);
     readln(arch, VToneladas[N]);
   end;
   close(arch);
 end;

procedure porcentajesToneladasDeCadaCereal(VTipoCereal: TVByte; VToneladas: TVReal; N: byte);
var
  i: byte;
  totalToneladas, totalTrigo, totalSoja, totalMaiz, totalGirasol: real;
begin
  totalToneladas := 0;
  totalTrigo := 0;
  totalGirasol := 0;
  totalMaiz := 0;
  totalSoja := 0;
  for i := 1 to N do
  begin
    case VTipoCereal[i] of
    1: totalTrigo := totalTrigo + VToneladas[i];
    2: totalGirasol := totalGirasol + VToneladas[i];
    3: totalSoja := totalSoja + VToneladas[i];
    4: totalMaiz := totalMaiz + VToneladas[i];
    end;
  end; //Fin del for
  totalToneladas := totalTrigo + totalGirasol + totalSoja + totalMaiz;
  if totalToneladas > 0 then
     begin
       writeln('Trigo: ', ((totalTrigo/totalToneladas)*100):8:2, '% ');
       writeln('Girasol: ', ((totalGirasol/totalToneladas)*100):8:2, '%');
       writeln('Soja: ', ((totalSoja/totalToneladas)*100):8:2, '%');
       writeln('Maiz: ', ((totalMaiz/totalToneladas)*100):8:2, '%');
     end
  else
      writeln('No se registraron toneladas.');
end;

function buscarPatente(VPatentes: TVSt7; N: byte; patente: st7): byte;
var
  i: byte;
begin
  i := 1;
  while (i <= N) and (VPatentes[i] <> patente) do
        i := i + 1;
  if (i <= N) then
     buscarPatente := i
  else
    buscarPatente := 0;

end;

function nombreCereal(VTipoCereal: TVByte; posPatente: byte): st7;
begin
  case VTipoCereal[posPatente] of
  1: nombreCereal := 'Trigo';
  2: nombreCereal := 'Girasol';
  3: nombreCereal := 'Soja';
  4: nombreCereal := 'Maiz';
  else
    nombreCereal := 'N/E';
  end;
end;

procedure infoPatente(VClientes: TVSt4; VPatentes: TVSt7; VTipoCereal: TVByte; VToneladas: TVReal; N: byte; patente: st7);
var
  posPatente: byte;
begin
  posPatente := buscarPatente(VPatentes, N, patente);
  if posPatente <> 0 then
       writeln('Para la patente ', patente, ' --> ', nombreCereal(VTipoCereal,posPatente),',',VToneladas[posPatente]:5:2,',', VClientes[posPatente])
  else
      writeln('La patente no existe');
end;

procedure clientesQueSuperanXToneladas(VClientes: TVSt4; VToneladas: TVReal; N: byte; X: real; var superanX: TVSt4; var K: byte);
var
  i: byte;
begin
  K := 0;
  for i := 1 to N do
  begin
    if VToneladas[i] >= X then
       begin
         K := K + 1;
         superanX[K] := VClientes[i]
       end;
  end;
end;

procedure escribirVectorSt4(VTSt4: TVSt4; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
      begin
        write(VTst4[i]);
        if i < N then
           write(',')
        else
            writeln();
      end;
  writeln();
end;

procedure menu(var op: char);
begin
  writeln('Menu de opciones: ');
  writeln('A - Porcentaje de toneladas de cada cereal respecto del total.');
  writeln('B - Dada una patente, si es que existe, decir que tipo de cereal transporta, las toneladas y a que cliente pertenece. ');
  writeln('C - Generar un arreglo con los clientes que transportaron más de X toneladas, ordenado alfabeticamente.');
  writeln('D - Finalizar');
  writeln('');
  repeat
    write('Ingrese una opcion: ');
    readln(op);
    op := upcase(op);
  until (op >= 'A') and (op <= 'D');
  writeln('');
end;

var
  N, K: byte;
  clientes, superanX: TVSt4;
  patentes: TVSt7;
  tipoCereal: TVByte;
  toneladas: TVReal;
  op: char;
  patente: st7;
  X: real;

begin
  generarIngresoCamiones(clientes, patentes,tipoCereal, toneladas, N);
  repeat
    menu(op);
    case op of
    'A':
      begin
      porcentajesToneladasDeCadaCereal(tipoCereal, toneladas, N);
      writeln(' ');
      readln();
      clrscr;
      end;
    'B':
      begin
        write('Ingrese una patente: ');
        readln(patente);
        infoPatente(clientes, patentes, tipoCereal, toneladas, N, patente);
        readln();
        clrscr;
      end;
    'C':
      begin
      repeat
        write('Ingrese cantida de toneladas: ');
        readln(X);
      until (X >= 0);
      clientesQueSuperanXToneladas(clientes, toneladas, N, X, superanX, K);
      escribirVectorSt4(superanX, K);
      readln();
      clrscr;
      end;
    end;
  until op = 'D';
  readln();
end.

