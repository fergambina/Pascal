program taxis;

const
  MAXLICENCIA = 100;

type
  TVReal = array[1..MAXLICENCIA] of real;
  TVWord = array[1..MAXLICENCIA] of word;
  st16 = string[16];
  st4 = string[4];

//Devuelve la posicion de la licencia si la encuentra y si no devuelve cero.   El vector licencia esta ordenado. Usar busqueda binaria.
function buscarLicencia(VLicencia: TVWord; N, licencia: word): byte;
var
  i: byte;
begin
  i := 1;
  while (i <= N) and (VLicencia[i] <> licencia) do
        i := i + 1;
  if (i <= N) then
    buscarLicencia := i
  else
    buscarLicencia := 0;
end;

//Resumen de los viajes no cancelados para cada unidad y cantidad de viajes cancenlados en el 2024.
procedure cargarViajes(var VLicencia, VCantViajes: TVWord; var VTotalRecaudado, VDemoraProm: TVReal; var N: byte);
var
  arch: text;
  fechaHora: st16;
  posLicencia, posInserta, cantViajesCancelados, i: byte;
  licencia: word;
  costo: real;
  VDemoraTotal: TVReal;
  aux: char;
  demora: integer;
  anio: st4;
begin
  assign(arch, 'viajes.txt');
  reset(arch);
  N := 0;
  cantViajesCancelados := 0;
  while not eof (arch) do
  begin
    read(arch, licencia, aux, fechaHora, demora);
    anio := copy(fechaHora, 1, 4);
    if (demora <> -1) and (anio = '2024')  then
      begin
        readln(arch, costo);
        posLicencia := buscarLicencia(VLicencia, N, licencia);
        if posLicencia = 0 then  //Licencia nueva --> insertar ordenadamente.
          begin
            posInserta := N;
            while (posInserta > 0) and (VLicencia[posInserta] > licencia) do
            begin
              VLicencia[posInserta + 1] := VLicencia[posInserta];
              posInserta := posInserta - 1
            end;
            VLicencia[posInserta + 1] := licencia;
            VCantViajes[posInserta + 1] := 1;
            VDemoraTotal[posInserta + 1] := demora;
            VTotalRecaudado[posInserta + 1] := costo;
            N := N + 1;
          end
        else
            begin
               VCantViajes[posLicencia] := VCantViajes[posLicencia] + 1;
               VDemoraTotal[posLicencia] := VDemoraTotal[posLicencia] + demora;
               VTotalRecaudado[posLicencia] := VTotalRecaudado[posLicencia] + costo;
            end;
      end
    else   //demora = -1
      begin
        cantViajesCancelados := cantViajesCancelados + 1;
        readln(arch);
      end;

  end; //Fin del ciclo while
  close(arch);
  for i := 1 to N do
           VDemoraProm[i] := VDemoraTotal[i] / VCantViajes[i];
  writeln('Cantidad de viajes cancelados: ', cantViajesCancelados);
end;

procedure mostrarInfoLicencia(VLicencia: TVWord; VCantViajes: TVWord; VDemoraProm, VTotalRecaudado: TVReal; N: byte);
var
  i: byte;
begin
  for i:= 1 to N do
      begin
        writeln('Licencia: ', VLicencia[i]);
        writeln('Cantidad de viajes: ',VCantViajes[i]);
        writeln('Demora promedio: ', VDemoraProm[i]:5:2);
        writeln('Total recaudado: ', VTotalRecaudado[i]:5:2);
        writeln();
      end;
  writeln();
end;

//a)
procedure licenciasConMayorDemoraPromedio(VLicencias: TVWord; VDemoraProm: TVReal; N: byte);
var
  i, K: byte;
  mayorDem: real;
  licMayor: TVWord;  //Guardo en un vector las licencias que tienen misma demora promedio (mayor).
begin
  mayorDem := 0;
  K := 0;

  for i := 1 to N do
  begin
    if VDemoraProm[i] > mayorDem then
    begin
      mayorDem := VDemoraProm[i];
      K := 1;
      licMayor[K] := VLicencias[i];
    end
    else
        if VDemoraProm[i] = mayorDem then
        begin
          K := K + 1;
          licMayor[K] := VLicencias[i];
        end;
  end;  //Fin del for

  writeln('Numero(s) de licencia con mayor demora promedio (', mayorDem:0:2, ' min):');
  for i := 1 to K do
    writeln(licMayor[i]);
end;

//b)
function recaudacionPromedioPorLic(VTotalRecaudado: TVReal; VCantViajes: TVWord; posLicencia: byte): real;
begin
  recaudacionPromedioPorLic := VTotalRecaudado[posLicencia] / VCantViajes[posLicencia];
end;

var
  VCantViajes: TVWord;
  VLicencia: TVWord;
  VTotalRecaudado, VDemoraProm: TVReal;
  N: byte;
  licencia, posLicencia: word;

begin
  cargarViajes(VLicencia, VCantViajes, VTotalRecaudado, VDemoraProm, N);
  mostrarInfoLicencia(VLicencia, VCantViajes, VDemoraProm, VTotalRecaudado, N);
  licenciasConMayorDemoraPromedio(VLicencia, VDemoraProm, N);
  writeln();
  write('Ingrese licencia: ');
  readln(licencia);
  posLicencia := buscarLicencia(VLicencia, N, licencia);
  if posLicencia <> 0 then
     writeln(recaudacionPromedioPorLic(VTotalRecaudado, VCantViajes, posLicencia):5:2)
  else
    writeln('No existe dicha licencia');
  readln();
end.                             }
