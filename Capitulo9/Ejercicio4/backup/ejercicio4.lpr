program ejercicio4;

type
  st4 = string[4];
  TRArticulo = record
    codArticulo: st4;
    talle: char;
    color, cantPrendas: byte;
    costo: real;
  end;
  TArArticulos = file of TRArticulo;

  procedure cargarArticulos(var articulos: TArArticulos);
  var
    arch: text;
    RA: TRArticulo;
    aux: char;
  begin
    assign(arch, 'articulos.txt');
    reset(arch);
    rewrite(articulos);
    while not eof(arch) do
    begin
      readln(arch, RA.codArticulo, aux, RA.talle, RA.color, RA.cantPrendas, RA.costo);
      write(articulos, RA);
    end;
    RA.codArticulo := 'ZZZZ';
    write(articulos, RA);
    close(arch);
    close(articulos);
  end;

  procedure listarArticulos(var articulos: TArArticulos);
  var
    RA: TRArticulo;
  begin
    reset(articulos);
    writeln('Listado de articulos: ');
    writeln('-----------------------------------------------------------');
    writeln('Codigo | Talle | Color | Cantidad de prendas | Precio costo');
    writeln('-----------------------------------------------------------');
    read(articulos, RA);
    while not eof (articulos) do
    begin
      writeln(RA.codArticulo, RA.talle:8, RA.color:7, RA.cantPrendas:15, RA.costo:22:2);
      read(articulos, RA);
    end;
    close(articulos);
  end;

  {procedure listado(var articulos: TArArticulos);
  var
    RA: TRArticulo;
    cantPorTalle, cantTotal, cantNegras: word;
    precioCosto: real;
    codArticuloAct: st4;
    talleAct: char;
    colorAct: byte;
  begin
    cantTotal := 0;
    cantNegras := 0;
    reset(articulos);
    read(articulos, RA);
    writeln('-------------------------------------------');
    writeln('Stock de prendas');
    writeln('-------------------------------------------');
    while not eof (articulos) do
    begin
      codArticuloAct := RA.codArticulo;
      writeln('Codigo: ', RA.codArticulo);
      writeln('Talle | Cantidad | Precio Costo');
      while codArticuloAct = RA.codArticulo do
      begin
        cantPorTalle := 0;
        precioCosto := 0;
        talleAct := RA.talle;
        while (codArticuloAct = RA.codArticulo) and (talleAct = RA.talle) do
        begin
          cantPorTalle := cantPorTalle + RA.cantPrendas;
          if RA.color = 1 then
             cantNegras := cantNegras + RA.cantPrendas;
          precioCosto := precioCosto + RA.costo;
          read(articulos, RA);
        end;
        writeln(talleAct, cantPorTalle:12, precioCosto:13:2);
        cantTotal := cantTotal + cantPorTalle;
      end;
      writeln('----------------------------------------------------------------');
    end;
    writeln('Cantidad total: ', cantTotal);
    writeln('Porcentaje de prendas negras: ', (cantNegras / cantTotal)*100:5:2);
  end;}

var
  articulos: TArArticulos;

begin
  assign(articulos, 'articulos.dat');
  cargarArticulos(articulos);
  listarArticulos(articulos);
  listado(articulos);
  readln;
end.

