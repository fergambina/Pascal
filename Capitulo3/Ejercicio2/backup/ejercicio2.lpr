program ejercicio2;

const
  SUELDO_BASICO=15000;
  ANTIGUEDAD_5=0.05;
  ANTIGUEDAD_6_10=0.08;
  ANTIGUEDAD_11_15=0.12;
  ANTIGUEDAD_15=0.20;
  CARGAS_SOCIALES=0.11;
  SEGURO=500;

var
  cantEmpleados, antiguedad, i: byte;
  nombre, nomSueldoMax: string[10];
  sueldo, sueldoMax, acumSueldos, promSueldos: real;


begin
  write('Ingrese cantidad de empleados: ');
  readln(cantEmpleados);
  sueldoMax:=0;
  acumSueldos:=0;
  nomSueldoMax:='';
  for i:=1 to cantEmpleados do
  begin
    write('Ingrese nombre del empleado: ');
    readln(nombre);
    write('Ingrese antiguedad: ');
    readln(antiguedad);
    sueldo:=SUELDO_BASICO;
    if antiguedad<=5 then
       sueldo:=sueldo+ANTIGUEDAD_5*SUELDO_BASICO
    else
      if antiguedad<=10 then
         sueldo:=sueldo+ANTIGUEDAD_6_10*SUELDO_BASICO
      else
        if antiguedad<=15 then
           sueldo:=sueldo+ANTIGUEDAD_11_15*SUELDO_BASICO
        else
          sueldo:=sueldo+ANTIGUEDAD_15*SUELDO_BASICO;
    sueldo:=sueldo-SUELDO_BASICO*CARGAS_SOCIALES-SEGURO;
    writeln('El empleado ', nombre, ' cobra $', sueldo:8:2);
    if sueldo>sueldoMax then
       begin
            sueldoMax:=sueldo;
            nomSueldoMax:=nombre;
       end;
    acumSueldos:=acumSueldos+sueldo;

  end;
  writeln('El empleado que mas cobra es: ', nomSueldoMax);
  if cantEmpleados>0 then
     writeln('El monto promedio de los sueldos es de $', (acumSueldos/cantEmpleados):8:2)
  else
    writeln('No se ingresaron empleados');
  readln();

end.

