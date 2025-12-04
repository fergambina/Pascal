program elelementopuedeonoestar;


function estaPos(V: TV; N: byte; X: integer): byte;
var
  i: byte;
begin
  i := 1;
  while (i <= N) and (V[i] <> X) do
        i := i + 1;
  if (i <= N) then
     estaPos := i
  else
    estaPos := 0;
end;

function esta(V: TV; N: byte, X: integer): booelan;
var
  i: byte;
begin
  i := 1;
  while (i < N) and (V[i] <> X) do
        i := i + 1;
  esta := V[i]=X;
end;

begin
end.

