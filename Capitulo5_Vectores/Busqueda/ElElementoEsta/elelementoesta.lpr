program elelementoesta;

function busca(V: TV; X: integer): byte;
var
  i: byte;
begin
  i := 1;
  while (V[i] <> X) do
        i := i + 1;
  busca := i;
end;

begin
end.

