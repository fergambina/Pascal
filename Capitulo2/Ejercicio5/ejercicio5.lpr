program ejercicio5;

var
  num1, num2, num3, mayor: integer;

begin
  writeln('Ingrese tres numeros: ');
  readln(num1, num2, num3);
  //Alternativas secuenciales
  mayor:=num1;
  if num2 > mayor then
     mayor:=num2;
  if num3 > mayor then
     mayor:=num3;
  writeln('El mayor numero ingresado es: ', mayor);
  //Alternativas anidadas con expresiones lógicas compuestas
  writeln('Ingrese tres numeros: ');
  readln(num1, num2, num3);
  if (num1>num2) and (num1>num3) then
     mayor:=num1
  else
      if (num2>num1) and (num2>num3) then
         mayor:=num2
      else
          mayor:=num3;
  writeln('El mayor numero ingresado es: ', mayor);


  //Alternativas anidadas con expresiones lógicas simples
  writeln('Ingrese tres numeros: ');
  readln(num1, num2, num3);
  if num1>num2 then
     if num1>num3 then
        mayor:=num1
     else
         mayor:=num3
  else
      if num2>num3 then
         mayor:=num2
      else
       mayor:=num3;
   writeln('El mayor numero ingresado es: ', mayor);


  readln();
end.

