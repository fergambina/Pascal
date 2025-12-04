program ejercicio10;

var
  prim,seg: integer;
  arch: text;

begin
  assign(arch,'datos.TXT');
  reset(arch);
  prim:=-9999;
  frecuencia:=1;
  while not eof(arch) do
  begin
    read(arch,seg);
    if prim=seg then
       frecuencia := frecuencia + 1
    else
      begin
        writeln('Numero: ', prim, ' Frecuencia: ', frecuencia);
        seg:=prim;
        frencuencia:=1;
      end;
  end;
  close(arch);
  readln();
end.

