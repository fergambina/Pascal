program CalculoEmbaldosado;

const
  LARGO_TERRENO = 10;
  ANCHO_TERRENO = 30;
  SUPERFICIE_TERRENO = LARGO_TERRENO * ANCHO_TERRENO;
  LADO_BALDOSA = 0.25;
  SUPERFICIE_BALDOSA = LADO_BALDOSA * LADO_BALDOSA;

var
  LargoZona, AnchoZona, SuperficieZona, PorcentajeTerreno: real;
  CantidadBaldosas: word;

begin
  //EVITAR REDUNDANCIAS. PRESTAR ATENCION QUE VARIABLES CREAR (SI SE VAN A USAR DESPUES O NO).
  write('Ingrese el largo de la superficie a embaldosar (metros): ');
  readln(LargoZona);
  write('Ingrese el ancho de la superficie a embaldosar (metros): ');
  readln(AnchoZona);
  SuperficieZona:= LargoZona * AnchoZona;
  PorcentajeTerreno := (SuperficieZona/SUPERFICIE_TERRENO) * 100;
  CantidadBaldosas:= round(SuperficieZona/SUPERFICIE_BALDOSA);
  writeln('La superficie epresenta el ', PorcentajeTerreno:0:2, '% del total del terreno.');
  writeln('Se deben comprar ', CantidadBaldosas, ' baldosas para cubir la superficie.');
  readln();
end.

