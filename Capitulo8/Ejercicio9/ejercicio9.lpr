program ejercicio9;

function digitosCrecientes(N, ant: integer): boolean;
begin
  if N = 0 then
     digitosCrecientes := true
  else
      if N mod 10 <= ant then
         digitosCrecientes := digitosCrecientes(N div 10, N mod 10)
      else
          digitosCrecientes := false;
end;

var
  N: integer;

begin
  readln(N);
  writeln(digitosCrecientes(N div 10, N mod 10));
  readln;
end.

