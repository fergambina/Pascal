program ejercicio4;

function cadenaInvertida(palabra: string; longPal: byte): string;
begin
  if longPal = 1 then
     cadenaInvertida := palabra[longPal]
  else
    begin
      cadenaInvertida := palabra[longPal] + cadenaInvertida(palabra, longPal - 1);
    end;
end;

var
  palabra: string;
  longPal: byte;

begin
  write('Ingrese una palabra: ');
  readln(palabra);
  longPal := length(palabra);
  writeln;
  writeln('==> Palabara invertida: ', cadenaInvertida(palabra, longPal));
  readln();
end.

