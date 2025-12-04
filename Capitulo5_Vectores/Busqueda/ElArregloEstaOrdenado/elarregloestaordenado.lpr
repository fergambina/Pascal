program elarregloestaordenado;

function BuscaOrd(V: TV; N: byte; X: integer): byte;
var
  i: byte;
begin
  i := 1;
  while (i < N) and (X > V[i]) do
        i := i + 1;
  if V[i] = X then
     BuscaOrd := i
  else
    BuscaOrd := 0;
end;

begin
end.

