program ejercicio20;

var
  arch: text;
  num, sumNum: integer;
  cantNum: byte;
  enSubconjunto: boolean;

begin
  enSubconjunto := false;
  sumNum := 0;
  cantNum := 0;
  assign(arch,'datos.txt');
  reset(arch);
  while not eof(arch) do
  begin
    read(arch, num);
    if num<0 then
       begin
         if enSubconjunto then  //Finaliza el subconjunto.
            begin
              if cantNum > 0 then
                 begin
                   writeln(sumNum/cantNum:8:2, ' ');
                 end;
              enSubconjunto := false;
              cantNum := 0;
              sumNum := 0;
            end;
          enSubconjunto := true;
       end;
    else
       if (num <> 0) and enSubconjunto then
          begin
            cantNum := cantNum + 1;
            sumNum := sumNum + num;
          end;
  end;
  close(arch);
  readln();
end.

