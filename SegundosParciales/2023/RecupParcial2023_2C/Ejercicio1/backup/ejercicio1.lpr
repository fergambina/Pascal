{Una empresa registra informacion sobre sus empleados en dos archivos de texto.

'Empleados.txt' con los siguientes datos:
 - Nombre y apellido (st30)
 - Codigo de area a la que pertenece (de 1 a 10)
 - Puesto que desempena (st10)
 - Horas que trabaja por mes

 'Salarios.txt' con los sueldos de cada puesto
 - Puesto (st10)
 - Sueldo por hora

 a) Calcular e informar en cuantos puestos se desempenan mas de X empleados (ingresado por el usuario)
 b) Generar y mostrar una estructura con el codigo de area y el sueldo promedio por empleado de aquellas areas
 que tengan empleados en todos los puestos.}

program ejercicio1;

const
  maxAreas = 10;
  maxPuestos = 4;
  max = 100;

type
  st30 = string[30]; //Nombre
  st10 = string[10]; //Puesto
  TMWord = array[1..maxAreas, 1..maxPuestos] of word;  //Cargo cantidad de horas trabajadas en cada puesto por area
  TMByte = array[1..maxAreas, 1..maxPuestos] of byte;  //Cargo cantidad de empleados en cada puesto por area
  TRegSalario = record
    puesto: st10;
    sueldoPorHora: real;
  end;
  TRegPuntoB = record
    codArea: byte;
    sueldoPromedio: real;
  end;
  TVTRegSalario = array[1..maxPuestos] of TRegSalario;
  TVTRegPuntoB = array[1..max] of TRegPuntoB;

  //CARGA DE DATOS

  procedure inicializarTMWord(var mat: TMWord);
  var
    i, j: Integer;
  begin
    for i := 1 to maxAreas do
      for j := 1 to maxPuestos do
        mat[i, j] := 0;
  end;

  procedure inicializarTMByte(var mat: TMByte);
  var
    i, j: Integer;
  begin
    for i := 1 to maxAreas do
      for j := 1 to maxPuestos do
        mat[i, j] := 0;
  end;

 procedure leerSalarios(var VSalarios: TVTRegSalario; var M: byte);
 var
    arch: text;
 begin
   assign(arch, 'salarios.txt');
   reset(arch);
   M := 0;
   while not eof(arch) do
   begin
     M := M + 1;
     with VSalarios[M] do
       readln(arch, puesto, sueldoPorHora);
   end;
   close(arch);
 end;

function buscarPosPuesto(VSalarios: TVTRegSalario; m: byte; puesto: st10): byte;
var
   i: byte;
begin
  i := 1;
  while (i <= m) and (VSalarios[i].puesto <> puesto) do
        i := i + 1;
  if (i <= m) then
     buscarPosPuesto := i
  else
    buscarPosPuesto := 0;
end;

procedure leerEmpleados(var matAcumHoras: TMWord; var matContEmpleados: TMByte; VSalarios: TVTRegSalario; M: byte);
var
   arch: text;
   nombre: st30;                        //N me lo da maxAreas
   codArea, posPuesto: byte;            //M de la matriz ya fue cargadado en leerSalarios
   puesto: st10;
   horas: word;
   aux: char;
begin
  assign(arch, 'empleados.txt');
  reset(arch);
  inicializarTMWord(matAcumHoras);
  inicializarTMByte(matContEmpleados);
  while not eof (arch) do
  begin
    readln(arch, nombre, codArea, aux, puesto, horas);
    posPuesto := buscarPosPuesto(VSalarios, M, puesto);
    if posPuesto <> 0 then
       begin
        matAcumHoras[codArea, posPuesto] := matAcumHoras[codArea, posPuesto] + horas;
        matContEmpleados[codArea, posPuesto] := matContEmpleados[codArea, posPuesto] + 1;
       end;
  end;
  close(arch);
end;

procedure mostrarReporte(matAcumHoras: TMWord; matContEmpleados: TMByte; VSalarios: TVTRegSalario; M: byte);
var
  i, j: integer;
begin
  writeln('Reporte de horas acumuladas y cantidad de empleados por Area y Puesto:');
  writeln('Area  Puesto           Horas Totales  Cantidad Empleados');
  for i := 1 to maxAreas do
    for j := 1 to M do
      if matContEmpleados[i, j] > 0 then
      begin
        write(i:4, '  ');
        write(VSalarios[j].puesto:15, '  ');
        write(matAcumHoras[i, j]:13, '  ');
        writeln(matContEmpleados[i, j]:18);
      end;
end;

//PUNTO A)


//Devuleve la cantidad de puestos en los que se desempenan mas de X elempleados.
function cantPuestosMasXEmpleados(matContEmpleados: TMByte; M: byte; X: byte): byte;
var
  i, j, contPuestos, contEmpleados: byte;
begin
  contPuestos := 0;
  for j := 1 to M do
  begin
    contEmpleados := 0;
    for i := 1 to maxAreas do
        contEmpleados := contEmpleados + matContEmpleados[i,j];
    if contEmpleados > X then
       contPuestos := contPuestos + 1;
  end;
  cantPuestosMasXEmpleados := contPuestos
end;

//PUNTO B

function tienenEmpleadosEnTodosLosPuestos(matContEmpleados: TMByte; i, M: byte): boolean;
var
  j: byte;
begin
  j := 1;
  while (j <= M) and (matContEmpleados[i,j] <> 0) do
        j := j + 1;
  if (j <= M) then
      tienenEmpleadosEnTodosLosPuestos := false
  else
    tienenEmpleadosEnTodosLosPuestos := true;
end;

procedure generarVector(var V: TVTRegPuntoB; var K: byte; matAcumHoras: TMWord; matContEmpleados: TMByte; M: byte; VSalarios: TVTRegSalario);
var
  i, j, totalEmpleados: byte;
  totalSueldo: real;
begin
   K := 0;
   for i := 1 to maxAreas do
   begin
     if tienenEmpleadosEnTodosLosPuestos(matContEmpleados, i, M) then
     begin
       totalSueldo := 0;
       totalEmpleados := 0;
       for j := 1 to M do
       begin
           totalSueldo := totalSueldo + (matAcumHoras[i,j]*VSalarios[j].sueldoPorHora);
           totalEmpleados := totalEmpleados + matContEmpleados[i,j];
       end;
       if totalEmpleados > 0 then
       begin
         K := K + 1;
         V[K].codArea := i;
         V[K].sueldoPromedio := totalSueldo / totalEmpleados;
       end;
     end;
   end;
end;

procedure mostrarVectorPromedios(VPromedios: TVTRegPuntoB; K: byte);
var
  i: byte;
begin
  writeln;
  writeln('Áreas con empleados en TODOS los puestos:');
  writeln('------------------------------------------');
  writeln('Área   | Sueldo Promedio');
  writeln('-------------------------');
  for i := 1 to K do
  begin
    writeln(VPromedios[i].codArea:5, '  | $', VPromedios[i].sueldoPromedio:0:2);
  end;
end;

var
  VSalarios: TVTRegSalario;
  M: byte;
  matAcumHoras: TMWord;
  matContEmpleados: TMByte;
  X: byte;
  VPromedios: TVTRegPuntoB;
  K: byte;

begin
  leerSalarios(VSalarios, M);
  leerEmpleados(matAcumHoras, matContEmpleados, VSalarios, M);
  mostrarReporte(matAcumHoras, matContEmpleados, VSalarios, M);
  write('Ingrese cantidad de empleados: ');
  readln(X);
  writeln('Cantidad de puestos con mas de ', X ,' empleados: ', cantPuestosMasXEmpleados(matContEmpleados, M, X));
  generarVector(VPromedios, K, matAcumHoras, matContEmpleados, M, VSalarios);
  mostrarVectorPromedios(VPromedios, k);
  readln();
end.

