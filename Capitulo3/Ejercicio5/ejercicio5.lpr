program ejercicio5;

var
  K, Q, multi, cont: word;

begin
  multi:=0;
  cont:=0;
  write('Ingrese K: ');
  readln(K);
  write('Ingrese Q: ');
  readln(Q);
  while (multi+K<Q) do
  begin
    cont:=cont+1;
    multi:=K*cont;
    writeln(multi);
   end;
end.

