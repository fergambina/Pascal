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

const
  maxElem = 100;

type
  st20 = string[20];
  st5 = string[5];
  TVSt20 = array[1..maxElem] of st20;
  TVSt5 = array[1..maxElem] of st5;
  TVByte = array[1..maxElem] of byte;
  TVReal = array[1..maxElem] of real;


 procedure generarIngresoCamiones(var VClientes: TVSt20; var VPatentes: TVSt5; var VTipoCereal: TVByte; var VToneladas: TVReal; var N: byte);
 var
   arch: text;
   {
   cliente: st20;
   patente: st7;
   tipoCereal: byte;
   toneladas: real;
   }
 begin
   assign(arch, 'datos.txt');
   reset(arch);
   N := 0;
   while not eof(arch) do
   begin
     N := N + 1;
     readln(arch, VClientes[N], VPatentes[N], VTipoCereal[N],VToneladas[N]);   //Para hacer esto debo saber si van en la pos N.
     {
     readln(arch, cliente, patente, tipoCereal, toneladas);
     N := N + 1;
     VClientes[N] := cliente;
     VPatentes[N] := patente;
     VTipoCereal[N] := tipoCereal;
     VToneladas[N] := toneladas;
     }
   end;
   close(arch);
 end;

procedure porcentajesCereal(VTipoCereal: TVByte; VToneladas: TVReal; N: byte);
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
    totalToneladas := totalToneladas + VToneladas[i];
    case VTipoCereal[i] of
    1: totalTrigo := totalTrigo + VToneladas[i];
    2: totalGirasol := totalGirasol + VToneladas[i];
    3: totalSoja := totalSoja + VToneladas[i];
    4: totalMaiz := totalMaiz + VToneladas[i];
    end;
  end;
  if totalToneladas > 0 then
     begin
       writeln('Trigo: ', ((totalTrigo/totalToneladas)*100):8:2);
       writeln('Girasol: ', ((totalGirasol/totalToneladas)*100):8:2);
       writeln('Maiz: ', ((totalMaiz/totalToneladas)*100):8:2);
       writeln('Soja: ', ((totalSoja/totalToneladas)*100):8:2);
     end;
end;

var
  clientes: TVSt20;
  patentes: TVSt5;
  tipoCereal: TVByte;
  toneladas: TVReal;

begin
  generarIngresoCamiones(clientes, patentes,tipoCereal, toneladas, N);
  porcentajesCereal(tipoCereal, toneladas, N);
  readln();
end.

