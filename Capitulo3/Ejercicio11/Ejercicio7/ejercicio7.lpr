program ejercicio7;

var
  contAlumnos, contAprobados: byte;
  nom: string[15];
  nota1, nota2, nota3, prom, porcAprobados: real;
  arch: text;

begin
  contAlumnos:=0;
  contAprobados:=0;
  assign(arch, 'datos.txt');
  reset(arch);
  while not eof(arch) do
  begin
    contAlumnos := contAlumnos + 1;
    readln(arch,nom,nota1,nota2,nota3);
    prom := (nota1 + nota2 + nota3) / 3;
    if prom<4 then
       writeln('El alumno ', nom,' esta desaprobado y su promedio es de ', prom:8:2)
    else
      begin
        contAprobados := contAprobados + 1;
        writeln('El alumno ', nom, ' esta aprobado y su promedio es de ', prom:8:2);
      end;
  end;
  porcAprobados := (contAprobados * 100) / contAlumnos;
  writeln('El porcentaje de alumnos aprobados es de ', porcAprobados:8:2);
  readln();
end.

