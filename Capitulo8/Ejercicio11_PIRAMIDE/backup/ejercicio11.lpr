program ejercicio11;

procedure recursivo(c,a,f: word); //c fila actual a elemento actual f fila final
begin
  write(a:4);
  if c < 2 then
     if a = f then
     begin
        writeln;
        recursivo(c + 1, c + 1, f);
     end
     else
       recursivo(c, a - 1, f)
end;


var
  c, a, f: word;

begin
  recursivo(1,1,9);
  readln;
end.

