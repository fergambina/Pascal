program ejercicio9;

const
  max = 15;

type
  TMChar = array[1..max,1..max] of char;
  TMWord = array[1..max,1..max] of byte;

procedure cargarTableros(var T1: TMChar; var T2: TMWord; var N: byte);
var
  arch: text;
  i, j: byte;
begin
  assign(arch, 'datos.txt');
  reset(arch);
  readln(arch, N);
  for i := 1 to N do
  begin
    for j := 1 to N do
        readln(arch, T1[i,j], T2[i,j]);
  end;
  close(arch);
end;

procedure escribirMatrizTMChar(T1: TMChar; N: byte);
var
  i, j: byte;
begin
  for i := 1 to N do
  begin
    for j := 1 to N do
        write(T1[i,j]:4);
    writeln;
  end;
  writeln;
end;

procedure escribirMatrizTMWord(T2: TMWord; N: byte);
var
  i, j: byte;
begin
  for i := 1 to N do
  begin
    for j := 1 to N do
        write(T2[i,j]:4);
    writeln;
  end;
  writeln;
end;


//Devuelve el caracter que pertenece al color predominante o '0' si son iguales
function determinarColorPredominante(T1: TMChar; N: byte): char;
var
  i, j, contA, contR: byte;
begin
  contA := 0;
  contR := 0;
  for i := 1 to N do
  begin
    for j := 1 to N do
        case T1[i,j] of
        'A': contA := contA + 1;
        'R': contR := contR + 1;
        end;
  end;
  if contA > contR then
     determinarColorPredominante := 'A'
  else
    if contA = contR then
       determinarColorPredominante := '0'
    else
      determinarColorPredominante := 'R';
end;

function determinarColorConMasFichas(T1: TMChar; T2: TMWord; N: byte): char;
var
  i, j: byte;
  contFichasA, contFichasR: word;
begin
  contFichasA := 0;
  contFichasR := 0;
  for i := 1 to N do
  begin
    for j := 1 to N do
    case T1[i,j] of
    'A': contFichasA := contFichasA + T2[i,j];
    'R': contFichasR := contFichasR + T2[i,j];
    end;
  end;
  if contFichasA > contFichasR then
    determinarColorConMasFichas := 'A'
  else
    if contFichasA = contFichasR then
      determinarColorConMasFichas := '0'
    else
      determinarColorConMasFichas := 'R';
end;

function obtenerCantidadColumnasDeUnSoloColor(T1: TMChar; N: byte): byte;
var
  i, j, cont: byte;
  primerColor: char;
begin
  cont := 0;
  for j := 1 to N do
  begin
    primerColor := T1[1,j];
    i := 2;
    while (i <= N) and (T1[i,j] = primerColor) do
          i := i + 1;
    if i > N then
      cont := cont + 1;
  end;
  obtenerCantidadColumnasDeUnSoloColor := cont;
end;

var
  T1: TMChar;
  T2: TMWord;
  N: byte;
  colorPredominante, colorConMasFichas: char;


begin
  cargarTableros(T1, T2, N);
  escribirMatrizTMChar(T1, N);
  escribirMatrizTMWord(T2, N);
  colorPredominante := determinarColorPredominante(T1, N);
  case colorPredominante of
  'A': writeln('El color mas predominante es el azul');
  'R': writeln('El color mas predominante es el rojo');
  else
    writeln('No hay color predominante');
  end;
  writeln;
  colorConMasFichas := determinarColorConMasFichas(T1, T2, N);
  case colorConMasFichas of
  'A': writeln('El color con mas fichas es el azul');
  'R': writeln('El color con mas fichas es el rojo');
  else
    writeln('No hay un color con mas fichas');
  end;
  writeln;
  writeln('==> Cantidad de columnas de un solo color: ', obtenerCantidadColumnasDeUnSoloColor(T1, N));
  readln();
end.

