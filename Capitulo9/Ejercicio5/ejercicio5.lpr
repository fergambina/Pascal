program ejercicio5;

type
  TRNotas = record
    mat: word;
    notaMat, notaFisica1, notaQuimica1: real;
  end;
  TRInscripcion = record
    mat: word;
    quimica2, fisica2: byte;
  end;
  TArNotas = file of TRNotas;
  TArInscripciones = file of TRInscripcion;

  procedure cargaNotas(var notas: TArNotas);
  var
    arch: text;
    RN: TRNotas;
  begin
    assign(arch, 'notas.txt');
    reset(arch);
    rewrite(notas);
    while not eof (arch) do
    begin
      readln(arch, RN.mat, RN.notaMat, RN.notaFisica1, RN.notaQuimica1);
      write(notas, RN);
    end;
    close(arch);
    close(notas);
  end;

  procedure listaNotas(var notas: TArNotas);
  var
    RN: TRNotas;
  begin
    reset(notas);
    read(notas, RN);
    writeln('------------------------------------------------------------');
    writeln('                     Listado de notas                       ');
    writeln('------------------------------------------------------------');
    writeln('Matricula | Nota Matematica | Nota Fisica 1 | Nota Quimica 1');
    writeln('------------------------------------------------------------');
    while not eof (notas) do
    begin
      writeln(RN.mat:7, RN.notaMat:14:2, RN.notaFisica1:16:2, RN.notaQuimica1:17:2);
      read(notas, RN);
    end;
    close(notas);
  end;

  procedure cargaInscripciones(var inscripciones: TArInscripciones);
  var
    arch: text;
    RI: TRInscripcion;
  begin
    assign(arch, 'inscripciones.txt');
    reset(arch);
    rewrite(inscripciones);
    while not eof (arch) do
    begin
      readln(arch, RI.mat, RI.quimica2, RI.fisica2);
      write(inscripciones, RI);
    end;
    close(arch);
    close(inscripciones)
  end;

  procedure listaInscripciones(var inscripciones: TArInscripciones);
  var
    RI: TRInscripcion;
  begin
    reset(inscripciones);
    read(inscripciones, RI);
    writeln('---------------------------------');
    writeln('    Listado de inscripciones     ');
    writeln('---------------------------------');
    writeln('Matricula | Quimica 2 | Fisica 2');
    writeln('---------------------------------');
    while not eof (inscripciones) do
    begin
      writeln(RI.mat:7, RI.quimica2:10, RI.fisica2:11);
      read(inscripciones, RI);
    end;
    close(inscripciones);
  end;

  procedure listadoDeAlumnosQueNoCumplenRequisitos(var notas: TArNotas; var inscripciones: TArInscripciones);
  var
    RN: TRNotas;
    RI: TRInscripcion;
  begin
    reset(notas);
    reset(inscripciones);
    read(notas, RN);
    read(inscripciones, RI);
    writeln('Matricula de alumnos que no cumplen con las equivalencias exigidas: ');
    while not eof (notas) or not eof (inscripciones) do
    begin
      if RN.mat < RI.mat then
         read(notas, RN)
      else
        if RN.mat > RI.mat then
        begin
           if (RI.fisica2 = 1) or (RI.quimica2 = 1) then
              writeln(RI.mat);
           read(inscripciones, RI);
        end
        else
        begin
          if ((RI.quimica2 = 1) and not (RN.notaQuimica1 >=4)) or ((RI.fisica2 = 1) and not ((RN.notaMat >= 4) and (RN.notaFisica1 >= 4))) then
             writeln(RN.mat);
          read(notas, RN);
          read(inscripciones, RI);
        end;
    end;
    close(notas);
    close(inscripciones);
  end;

var
  notas: TArNotas;
  inscripciones: TArInscripciones;

begin
  assign(notas, 'notas.dat');
  assign(inscripciones, 'inscripciones.dat');
  cargaNotas(notas);
  listaNotas(notas);
  writeln;
  cargaInscripciones(inscripciones);
  listaInscripciones(inscripciones);
  writeln;
  listadoDeAlumnosQueNoCumplenRequisitos(notas, inscripciones);
  readln;
end.

