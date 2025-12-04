program project1;

const
  maxNivel = 5;
  maxPlaza = 3;

type
  TMReal = array[1..maxNivel, 1..maxPlaza] of real;
  TMWord = array[1..maxNivel, 1..maxPlaza] of word;
  TRegNivel = record
    nivel, totalAutos: byte;
    tiempoProm: real;
  end;
  TVTRegNivel = array[1..maxNivel] of TRegNivel;

  function cumpleCondicion(matAutos: TMWord; i, M: byte): boolean;
  var
    j: byte;
  begin
    j := 1;
    while (j <= M) and (matAutos[i,j] <> 0) do
          j := j + 1;
    if (j <= M) then
       cumpleCondicion := false
    else
      cumpleCondicion := true;
  end;

  procedure generarArreglo(matAutos: TMWord; matHoras: TMReal; N, M: byte; var VNiveles: TVTRegNivel; var K: byte);
  var
    j, i: byte;
    tiempoTotal: real;
  begin
    K := 0;
    for i := 1 to N do
    begin
      if cumpleCondicion(matAutos, i, M) then
      begin
        K := K + 1;
        tiempoTotal := 0;
        VNiveles[K].totalAutos := 0;
        VNiveles[K].nivel := i;
        for j := 1 to M do
        begin
            VNiveles[K].totalAutos := VNiveles[K].totalAutos + matAutos[i,j];
            tiempoTotal := tiempoTotal + matHoras[i,j];
        end;
        VNiveles[K].tiempoProm := tiempoTotal / VNiveles[K].totalAutos;
      end;
    end;
  end;

  procedure mostrarArreglo(VNiveles: TVTRegNivel; K: byte);
  var
    i: byte;
  begin
    for i := 1 to K do
    begin
      writeln('Nivel: ', VNiveles[i].nivel);
      writeln('Total de autos: ', VNiveles[i].totalAutos);
      writeln('Tiempo promedio de ocupacion por auto: ' VNiveles[i].tiempoProm);
    end;
  end;

var
  matHoras: TMReal;
  matAutos: TMWord;
  N, M, K: byte;
  VNiveles: TVTRegNivel;

begin
  //Carga las matrices
  generarArreglo(matAutos, matHoras, N, M, VNiveles, K);


end.

