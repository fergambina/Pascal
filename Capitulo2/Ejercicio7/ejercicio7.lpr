program ejercicio7;

const
  IVA=1.21;
  PRECIO_BASE_UNITARIO_H=1000;
  PRECIO_BASE_UNITARIO_M=1200;
  DESCUENTO_PROMO=0.95;
  DESCUENTO_MAYORISTA=0.93;


var
  TipoCamisa, TalleCamisa: char;
  Importe, precioUnitario: real;
  Cantidad: byte;
  esValido: boolean;


begin
  esValido:=true;
  write('Ingrese tipo de camisa: ');
  readln(TipoCamisa);
  TipoCamisa:=upcase(TipoCamisa);
  write('Ingrese talle de camisa: ');
  readln(TalleCamisa);
  TalleCamisa:=upcase(TalleCamisa);
  write('Cuantas camisas va a comprar: ');
  readln(Cantidad);
  case TipoCamisa of
  'H': precioUnitario:=PRECIO_BASE_UNITARIO_H;
  'M': precioUnitario:=PRECIO_BASE_UNITARIO_M;
  else
    begin
      writeln('El tipo de camisa ingresado no es valido.');
      esValido:=false;
    end;
  end;

  if esValido then
     begin
       precioUnitario:=precioUnitario*IVA;
       if (TipoCamisa='H') and (TalleCamisa='S') or (TipoCamisa='M') and (TalleCamisa='X') then
          precioUnitario:=precioUnitario*DESCUENTO_PROMO;
       importe:=precioUnitario*Cantidad;
       if Cantidad>12 then
          importe:=importe*DESCUENTO_MAYORISTA;
       writeln('El importe a facturar es $', importe:8:2);
     end;


  readln();
end.



{if TipoCamisa='H' then
     begin
          Importe:= PRECIO_BASE_UNITARIO_H*IVA;
          if TalleCamisa='S' then
             Importe:=Importe*DESCUENTO_POR_TALLE; //DESCUENTO_POR_TALLE = DESCUENTO_PROMO
     end
  else
    if TipoCamisa='M' then
      begin
         Importe:=PRECIO_BASE_UNITARIO_M*IVA;
         if TalleCamisa='X' then
           Importe:=Importe*DESCUENTO_POR_TALLE;
      end
    else
      begin
           write('El tipo de camisa ingresado no es valido.');
           esValido:= false;
      end
  Importe:=Importe*Cantidad;

  if (TipoCamisa='H') or (TipoCamisa='M') then
    if Cantidad>12 then
      Importe:=Importe*DESCUENTO_MAYORISTA;

  if esValido then
    writeln('El importe a facturar es ',Importe:8:2); }

