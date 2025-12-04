program ejercicio7;

const
  max = 50;

type
  TMWord = array[1..max, 1..max] of word;
  TVWord = array[1..max] of word;

procedure inicializarMatricesAcumuladoras(var MAscensos, MDescensos: TMWord);
var
  i, j: byte;
begin
  for i := 1 to max do
  begin
    for j := 1 to max do
        begin
          MAscensos[i,j] := 0;
          MDescensos[i,j] := 0;
        end;
  end;
end;

procedure cargarInformacion(var MAscensos, MDescensos: TMWord; var N, M: byte);
var
  arch: text;
  cantAscensos, cantDescensos, parada, linea, maxParada, maxLinea: byte;
begin
  maxParada := 0;
  maxLinea := 0;
  inicializarMatricesAcumuladoras(MAscensos, MDescensos);
  assign(arch, 'datos.txt');
  reset(arch);
  while not eof(arch) do
  begin
    readln(arch, parada, linea, cantAscensos, cantDescensos);
    MAscensos[parada, linea] := MAscensos[parada, linea] + cantAscensos;
    MDescensos[parada, linea] := MDescensos[parada, linea] + cantDescensos;
    if parada > maxParada then
       maxParada := parada;
    if linea > maxLinea then
       maxLinea := linea;
  end;
  close(arch);
  N := maxParada;
  M := maxLinea;
end;

procedure escribirMatriz(mat: TMWord; N, M: byte);
var
  i, j: byte;
begin
  writeln('       ', 'Linea(s)');
  write('Parada ');
  for j := 1 to M do
    write(j:5);
  writeln;
  writeln('---------------------------------------------');

  for i := 1 to N do
  begin
    write('  ', i:3, ' |');
    for j := 1 to M do
      write(mat[i, j]:5);
    writeln;
  end;
end;

//Calcula el total de pasajeros que ascendieron en una parada determinada
//sumando los ascensos de todas las lineas de que pasan por esa parada.
function calcularTotalAscensosEnParada(matrizAscensos: TMWord; i, M: byte): word;
var
  j: byte;
  totalAscensos: word;
begin
  totalAscensos := 0;
  for j := 1 to M do
      totalAscensos := totalAscensos + matrizAscensos[i,j];
  calcularTotalAscensosEnParada := totalAscensos;
end;


//Calcula el total de pasajeros que descendieron en una parada determinada
//sumando los descensos de todas las lineas de que pasan por esa parada.
function calcularTotalDescensosEnParada(matrizDescensos: TMWord; i, M: byte): word;
var
  j: byte;
  totalDescensos: word;
begin
  totalDescensos := 0;
  for j := 1 to M do
      totalDescensos := totalDescensos + matrizDescensos[i,j];
  calcularTotalDescensosEnParada := totalDescensos;
end;


// Devuelve el número de la parada con la mayor cantidad de pasajeros que descendieron en total.
// Se analiza la suma de descensos por parada y se identifica la de mayor valor.
function obtenerParadaConMasDescensos(matrizDescensos: TMWord; N, M: byte): byte;
var
  i, paradaMaxima: byte;
  maximoDescensos: word;
  VTotalDescensosPorParada: TVWord;
begin
  for i := 1 to N do
    VTotalDescensosPorParada[i] := calcularTotalDescensosEnParada(matrizDescensos, i, M);
  paradaMaxima := 1;
  maximoDescensos := VTotalDescensosPorParada[paradaMaxima];
  for i := 2 to N do
      if VTotalDescensosPorParada[i] > maximoDescensos then
      begin
           maximoDescensos := VTotalDescensosPorParada[i];
           paradaMaxima := i;
      end;
   obtenerParadaConMasDescensos := paradaMaxima;
end;


// Cuenta la cantidad de paradas en las cuales el total de ascensos fue menor al 40% de los descensos
function obtenerCantidadDeParadasAscensosMenorA40Descensos(matrizAscensos, matrizDescensos: TMWord; N, M: byte): byte;
var
  i, cont: byte;
  totalAscensos, totalDescensos: word;
begin
  totalAscensos := 0;
  totalDescensos := 0;
  cont := 0;
  for i := 1 to N do
  begin
    totalAscensos := calcularTotalAscensosEnParada(matrizAscensos, i, M);
    totalDescensos := calcularTotalDescensosEnParada(matrizDescensos, i, M);
    if (totalDescensos > 0) and (totalAscensos < (totalDescensos * 40) / 100) then
      contador := contador + 1;
  end;
  obtenerCantidadDeParadasAscensosMenorA40Descensos := cont;
end;

var
  MAscensos, MDescensos: TMWord;
  N, M: byte;

begin
  begin
  cargarInformacion(MAscensos, MDescensos, N, M);

  writeln('==== MATRIZ DE ASCENSOS ====');
  escribirMatriz(MAscensos, N, M);
  writeln;

  writeln('==== MATRIZ DE DESCENSOS ====');
  escribirMatriz(MDescensos, N, M);
  writeln;

  writeln('===> Parada con mayor cantidad de descensos: ', obtenerParadaConMasDescensos(MDescensos, N, M));

  // Mostrar cantidad de paradas con ascensos < 40% de los descensos
  writeln('===> Cantidad de paradas donde los ascensos fueron menores al 40% de los descensos: ',
          obtenerCantidadDeParadasAscensosMenorA40Descensos(MAscensos, MDescensos, N, M));
  readln;
end;

end.

