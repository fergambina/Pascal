program ej16teoria;

var                            //este programa detecta comienzo de palabra cuando incia la palabra
  arch: text;
  car1, car2: char;
  contPal: word;

begin
  contPal := 0;
  assign(arch, 'datos.txt');
  reset(arch);
  car1 := ' '; //Fuerzo para que se haga blanco ya que en la primer palabra del archivo no hay un espacio.
  while car1 <> '.' do
  begin
    read(arch, car2);
    if (car1 = ' ') and (car2 <> ' ') and (car2 <> '.') then  //Comienzo de palabra. car2 debe ser distinto de
       contPal := contPal + 1;                                //blanco y distinto de punto por si viene el primer dato como un punto y la frase esta vacia
    car1 := car2;                                             //la  paloma . evito esta secuencia (dos blancos seguidos/blanco y punto)
  end;
  close(arch);
  writeln('El total de palabras es ', contPal);
  readln();
end.

