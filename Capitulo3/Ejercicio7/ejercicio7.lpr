program ejercicio7;

var
  contAlumnos, contAprobados: byte;
  nom: string[10];
  nota1, nota2, nota3, prom, porcAprobados: real;

begin
  contAlumnos:=0;
  contAprobados:=0;
  write('Ingrese nombre: ');
  readln(nom);
  while nom<>'***' do
  begin
    contAlumnos := contAlumnos + 1;
    repeat
      write('Ingrese nota 1: ');
      readln(nota1);
    until (nota1 >= 0) and (nota1 <= 10);
    repeat
      write('Ingrese nota 2: ');
      readln(nota2);
    until (nota2 >=0 ) and (nota2 <= 10);
    repeat
      write('Ingrese nota 3: ');
      readln(nota3);
    until (nota3 >= 0) and (nota3 <= 10);
    prom := (nota1 + nota2 + nota3) / 3;
    if prom<4 then
       writeln('El alumno esta desaprobado y su promedio es de ', prom:8:2)
    else
      begin
        contAprobados := contAprobados + 1;
        writeln('El alumno esta aprobado y su promedio es de ', prom:8:2);
      end;
    write('Ingrese nombre: ');
    readln(nom);
  end;
  porcAprobados := (contAprobados * 100) / contAlumnos;
  writeln('El porcentaje de alumnos aprobados es de ', porcAprobados:8:2);
  readln();
end.

