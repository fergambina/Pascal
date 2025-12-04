program ejercicio2;

function f(t: word): word;
begin
  if t = 0 then
     f := 1
  else
    if odd(t) then
       f := f(t - 1)
    else
      f := 1 + f(t - 1);
end;

var
  t: word;
begin
  write('Ingrese t: ');
  readln(t);
  writeln(f(t));
  readln();
end.

