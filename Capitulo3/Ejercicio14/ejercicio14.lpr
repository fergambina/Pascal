***
Bool:=false ;
Sum:=0;
Readln( x );
If x <>0 then
      Repeat
        Sum := Sum + x;
        If Sum > 100 then
         Bool :=true;
        Readln( x );
      Until ( x=0) or Bool;
Writeln(‘Resultado’,   Sum );
***

Lote1: 0        Resultado: 0
Lote2: 70 40 20 Resultado: 110
Lote3: 70 0     Resultado: 70

El codigo suma numeros hasta que se ingrese el numero 0 o la suma de esos numeros supere el 100.

***
sum:=0;
readln(x);
while (x<>0) and (sum<=100) do
begin
   sum := sum + x;
   readln(x);
end;
Writeln(‘Resultado’,   Sum );
***
