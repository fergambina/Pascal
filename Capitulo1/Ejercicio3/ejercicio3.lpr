program ejercicio3;

const
  PAGA_POR_HORA = 200;
  DESCUENTO_PREVISIONAL = 0.11;
  DESCUENTO_COBERTURA = 0.05;
  TASA_DESCUENTO_TOTAL = DESCUENTO_PREVISIONAL + DESCUENTO_COBERTURA;

type
  THoras = word;
  TMonto = real;

var
  HorasTrabajadas: THoras;
  SueldoBruto, SueldoNeto: TMonto;

begin
  write('Ingrese cantidad de horas trabajadas: ');
  readln(HorasTrabajadas);
  SueldoBruto:= HorasTrabajadas*PAGA_POR_HORA;
  SueldoNeto:= SueldoBruto*(1-TASA_DESCUENTO_TOTAL);
  writeln('El sueldo bruto del empleado es: $', SueldoBruto:8:2);
  writeln('El sueldo neto del empleado es: $', SueldoNeto:8:2);
  readln();
end.

