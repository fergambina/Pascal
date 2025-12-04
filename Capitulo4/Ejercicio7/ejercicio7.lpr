program ejercicio7;

function impuesto(resIncripto: char; facturacionTotal: real): real;
const
  IVA_RESPONSABLE = 21;     //PORCENTAJE DEL VALOR DE IVA
  IVA_NO_RESPONSABLE = 31;
begin
  if resIncripto = 'S' then
     impuesto := (IVA_RESPONSABLE*facturacionTotal)/100
  else
    impuesto := (IVA_NO_RESPONSABLE*facturacionTotal)/100;
end;

var
  numComercios, numMeses, i, j: byte;
  nombreComercio, comercioMenorFacturacion: string[20];
  tipoComercio: char;
  facturacionMesSinIVA, montoIVA, facturacionTotalSinIVA, minimaFacturacionSinIVA: real;

begin
  comercioMenorFacturacion := '';
  minimaFacturacionSinIVA := 9999;
  write('Ingrese cantidad de comercios: ');
  readln(numComercios);
  write('Ingrese cantidad de meses a facturar: ');
  readln(numMeses);
  for i:=1 to numComercios do
    begin
      facturacionTotalSinIVA := 0;
      write('Ingrese nombre del comercio: ');
      readln(nombreComercio);
      repeat
        write('Es responsable incripto (S/N)": ');
        readln(tipoComercio);
        tipoComercio := upcase(tipoComercio);
      until (tipoComercio = 'S') or (tipoComercio = 'N');
      for j:=1 to numMeses do
        begin
          repeat
            write('Ingrese importe facturado mensual sin IVA: ');
            readln(facturacionMesSinIVA);
          until facturacionMesSinIVA > 0;
          facturacionTotalSinIVA := facturacionTotalSinIVA + facturacionMesSinIVA;
        end;
      montoIVA := impuesto(tipoComercio, facturacionTotalSinIVA);
      writeln('Nombre: ', nombreComercio);
      writeln('Responsable inscripto: ', tipoComercio);
      writeln('Monto de IVA en los ', numMeses, ' meses: ', montoIVA:8:2);
      if tipoComercio = 'S' then
         if facturacionTotalSinIVA < minimaFacturacionSinIVA then
            begin
              minimaFacturacionSinIVA := facturacionTotalSinIVA;
              comercioMenorFacturacion := nombreComercio;
            end;
    end;
  if comercioMenorFacturacion <> '' then
     writeln('El comercio que menos facturo en total es: ', comercioMenorFacturacion)
  else
    writeln('No se registraron responsables inscriptos.');
  readln();
end.

