program ejercicio19;

var
  num, maxActual: integer;
  arch: text;
  enSubconjunto: boolean;

begin
  enSubconjunto := false;
  maxActual := -9999;
  assign(arch,'datos.txt');
  reset(arch);
  while not eof(arch) do
  begin
    read(arch, num);
    if num<0 then  //Si el numero es negativo estamos iniciando o terminando un subconjunto.
       begin
         if enSubconjunto then  //Si el numero es negativo y enSubconjunto es true entonces terminamos el subconjunto
            begin
              write(maxActual, ' ');  //Escribo el maximo de ese subconjunto y lo inicializo de vuelta
              maxActual:=-9999;
            end
         else
             enSubconjunto := true  //Iniciamos un subconjunto ya que enSubconjunto se vuelve true y el numero es negativo
       end
    else
        begin
          if enSubconjunto then       //Si el numero no es negativo y estamos en un subconjunto verificamos si el numero es el maximo o no
             if num > maxActual then
                maxActual := num;
        end;
  end;
  close(arch);
  readln();
end.

