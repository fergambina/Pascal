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
P, F o A que son los tipos de compra validos. En este caso la condicion se verefica despues de ejecutar el bloque,
es decir, se ejecuta al menos una vez. El repeat until requiere que al menos una vez se ejecute, por lo cual es
escencial cuando se requiere que el usuario ingrese y procese el dato sin importar que es correcto o no.
En el while, si el dato es valido, no se ejecuta el bloque de sentencia y la validacion se da por sentado
sin ejectuar el codigo del bloque. Sin embargo en el proceso de validacion queremos que se procese el dato
ingresado por lo menos una vez, y si no es correcto que se ejecute otra vez el proceso de validacion.
Eso es lo que hace el repeat until, lo hace mas natural.
