Readln( Tipo, Precio);  Tipo := Upcase(Tipo);
{P=panadería, F=fiambrería, A=almacén}
While (Tipo<>’P’) and (Tipo<>’F’) and (Tipo<>’A’) do
Begin
   Readln (Tipo);   Tipo := Upcase(Tipo);
End;

Leo el tipo de compra y el precio. Si el tipo de compra es distinto a P, F o A entonces ingreso al while
para que lo ingrese nuevamente.
La condicion se verifica antes de ingresar al bloque. Se puede usar un repeat until ya que se necesita que
se ingrese el tipo de compra por lo menos una vez y ahi verificar si es correcto o no.
Al while se puede ingresar 0 o mas veces. Por lo cual no es necesaria la potencialidad del while ya que si o
si debemos verificar si se ingreso correctamente el dato o no. Quedaria asi

repeat
      readln(tipo, precio);
      tipo := upcase(tipo);
until tipo='P' or tipo='F' or tipo='A';

Lo que hace el repeat until es repetir la accion de ingresar el tipo de compra hasta que sea
P, F o A que son los tipos de compra validos.
