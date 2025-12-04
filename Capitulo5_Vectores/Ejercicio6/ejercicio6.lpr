program ejercicio6;

type
  st100 = string[100];
  TVector = array[1..100] of char;

function numeroDePalabras(frase: st100): word;
var
  contPalabras, i: word;
  dentroPalabra: boolean;
begin
  dentroPalabra := false;
  contPalabras := 0;
  for i := 1 to length(frase) do
  begin
    if (frase[i] <> ' ') and (frase[i] <> '.') and (frase[i] <> ',') then
       begin
       if not dentroPalabra then
          begin
            contPalabras := contPalabras + 1;
            dentroPalabra := true;
          end;
       end
    else
        dentroPalabra := false;
  end;
  numeroDePalabras := contPalabras;
end;

function longPalabraMasLarga(frase: st100): word;
var
  i, longActual, longMax: word;
  dentroPalabra: boolean;
begin
  longMax := 0;
  dentroPalabra := false;
  for i := 1 to length(frase) do
  begin
    if (frase[i] <> ' ') and (frase[i] <> '.') and (frase[i] <> ',') then
       begin
            if dentroPalabra then
               longActual := longActual + 1
            else
              begin
                dentroPalabra := true;
                longActual := 1;
              end;
       end
    else
        dentroPalabra := false;
    if longActual > longMax then
       longMax := longActual;
  end;
  longPalabraMasLarga := longMax;
end;

procedure palabraAntesDiccionario(var pal: TVector; var N: byte; frase: st100);
var
  i, longMin, longActual: word;
  palActual, palMin: TVector;
  dentroPalabra: boolean;
begin
  dentroPalabra := false;
  longMin := 0;
  for i := 1 to length(frase) do
  begin
    if (frase[i] <> ' ') and (frase[i] <> '.') and (frase[i] <> ',') then
       if not dentroPalabra then
          begin
            dentroPalabra := true;
            longActual := 1;
            palActual[longActual] := frase[i];
          end
       else
           begin
             longActual := longActual + 1;
             palActual[longActual] := frase[i]
           end;
    else
    begin
        dentroPalabra := false;
        if longMin = 0 then
           begin
           longMin := longActual;
           for j := 1 to longActual do
                 palMin[j] := palActual[j];
           end
        else
            begin
                //Comparamos palActual con palMin
                j := 1;
                while (j <= longActual) and (j <= longMin) and (palAcual[j] = palMin[j])
                      j := j + 1;
                if (j > longActual) and (j <= longMin) then

            end;

    end;
 end;
end;



procedure menu(var op: char);
begin
  writeln('Menu de opciones: ');
  writeln('A - Numero de palabras que contiene');
  writeln('B - Longitud de la palabra mas larga');
  writeln('C - Palabra que aparece antes en el diccionario');
  writeln('D - Frecuencia de cada letra que aparece en la frase' );
  writeln('E - Finalizar');
  repeat
    write('Ingrese una opcion: ');
    readln(op);
  until (op >= 'A') and (op <= 'E');
end;



var
  frase: st100;
  op: char;

begin
  write('Ingrese una frase: ');
  readln(frase);
  repeat
    menu(op);
    case op of
    'A':
      writeln('El numero de palabras que contiene la frase es: ', numeroDePalabras(frase));
    'B':
      writeln('La longitud de la palabra mas larga es: ', longPalabraMasLarga(frase));
    {'C':
      ;
    'D':
      ; }
    end;
  until op = 'E';
end.

