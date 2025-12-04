program ejercicio11;

procedure recursivo(c,a,f: word); //c fila actual a elemento actual f fila final
begin
  write(a:4);
  if a > 1 then
     recursivo(c, a - 1, f)
  else
    begin
      writeln;
      if c < f then
         recursivo(c + 1, c + 1, f)
    end;
end;


var
  c, a, f: word;

begin
  recursivo(1,1,9);
  readln;
end.

