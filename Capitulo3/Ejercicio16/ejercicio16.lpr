program ejercicio16;


var
   cantVehiculos, i, cantViajes, menorCantKm, totalLitrosMenorKm, maxCantViajes: byte;
   patente, patenteMaxCantViajes: string[6];
   totLtsCons, totKmRecorridos, kmRecorridos: byte;


begin
  maxCantViajes := 0;
  menorCantKm := 9999;
  write('Ingrese cantidad de vehiculos: ');
  readln(cantVehiculos);
  for i:=1 to cantVehiculos do
  begin
    cantViajes := 0;
    totKmRecorridos := 0;
    write('Ingrese patente: ');
    readln(patente);
    write('Ingrese total de litros consumidos: ');
    readln(totLtsCons);
    write('Ingrese km recorridos por cada viaje: ');
    readln(kmRecorridos);
    while kmRecorridos <> 0 do
    begin
      totKmRecorridos := totKmRecorridos + kmRecorridos;
      cantViajes := cantViajes + 1;
      write('Ingrese km recorridos por cada viaje: ');
      readln(kmRecorridos);
    end;
    if totKmRecorridos <> 0 then
       begin
            writeln('La cantidad de litros por km recorrido por el auto ', i, ' es ', totLtsCons/totKmRecorridos:8:2);
            if totKmRecorridos < menorCantKm then
               begin
                    menorCantKm := totKmRecorridos;
                    totalLitrosMenorKm := totLtsCons;
               end;
       end;
    if cantViajes > maxCantViajes then
       begin
         maxCantViajes := cantViajes;
         patenteMaxCantViajes := patente;
       end;
  end;
  writeln('La patente del vehiculo que hizo mas viajes es: ', patenteMaxCantViajes);
  writeln('El total de litros que consumio el vehiculo que hizo la menor cantidad de vehiculos es: ', totalLitrosMenorKm);
  readln();
end.

