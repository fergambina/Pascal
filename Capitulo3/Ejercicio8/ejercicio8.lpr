program ejercicio8;

var
  Arch: text;
  A, Sum, Cont: integer;

begin
  Assign(Arch,'datos.TXT');
  reset(Arch);
  Sum := 0;
  Cont := 0;
  while not eof (Arch) do
    begin
      Readln(Arch,A);
      if A > 0 then
        begin
          Sum := Sum + A;
          Cont := Cont + 1;
        end;
    end;
    Close(Arch);
    if Cont <> 0 then
       writeln(Sum/Cont:8:2)
    else
        writeln('No hay numeros positivos.');
  readln();
end.


//Hace el promedio de los numeros positivos y su salida es 4.75.
