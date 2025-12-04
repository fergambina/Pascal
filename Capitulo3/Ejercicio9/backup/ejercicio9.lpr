program ejercicio9;

var
  arch: text;
  pri,seg: integer;
  estaOrdenado: boolean;

begin
  assign(arch,'datos.TXT');
  reset(arch);
  if eof(arch) then
     writeln('El archivo esta vacio.')
  else
    begin
      estaOrdenado := true;
      readln(arch, pri);
      while (not eof (arch)) and (estaOrdenado) do
        begin
          readln(arch, seg);
          if seg <= pri then
               estaOrdenado := false;
          pri := seg;
        end;
      if estaOrdenado then
         writeln('Estan ordenados en forma ascendente.')
      else
          writeln('No estan ordenados en forma ascendente.');
     end;
  close(arch);

  readln();
end.

