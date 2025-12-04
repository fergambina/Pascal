{Un archivo contiene palabras (letras mayúsculas, minúsculas, dígitos, caracteres especiales)
separadas entre sí por uno o más blancos. Se debe verificar para cada una si se trata de una contraseña
válida, y en ese caso grabarla en un archivo de salida. Indicar al final del proceso el porcentaje de
palabras que no son contraseñas válidas y mostrar la contraseña inválida más larga (puede no existir).
Una contraseña válida debe:
 estar conformada como mínimo por 8 caracteres,
 incluir obligatoriamente, al menos una letra mayúscula y al menos una minúscula
 incluir exactamente cuatro dígitos.
 no contener caracteres diferentes de letras y digitos. }


program ejercicio23;

var
  archE, archS: text;
  car: char;
  tieneMayuscula, tieneMinuscula, tieneCaracEspeciales: boolean;
  contCaracteres, contContrasenas, contContrasenasInvalidas, contDigitos, maxLongInvalida: word;
  contrasena, contraInvalidaMasLarga: string[50];

begin
  contContrasenas := 0;
  contContrasenasInvalidas := 0;
  maxLongInvalida := 0;
  assign(archE, 'entrada.txt');
  reset(archE);
  assign(archS, 'salida.txt');
  rewrite(archS);
  car := ' ';
  while car <> '.' do
  begin
    read(archE, car);
    while car = ' ' do
          read(archE, car);
    contrasena := '';
    contCaracteres := 0;
    contDigitos := 0;
    tieneMayuscula := false;
    tieneMinuscula := false;
    tieneCaracEspeciales := false;
    while (car <> ' ') and (car <> '.') do        //Armo la contraseña
    begin
      contrasena := contrasena + car;
      contCaracteres := contCaracteres + 1;
      if car in ['0'..'9'] then
         contDigitos := contDigitos + 1;
      else
        if not ((tieneMayuscula) and (tieneMinuscula) and (tieneCaracEspeciales)) then
         begin
           case car of
           'A'..'Z': tieneMayuscula := true;
           'a'..'z': tieneMinuscula := true;
           else
             tieneCaracEspeciales := true;
           end;
         end;
      read(archE, car);
    end; //Fin del while interno
    contContrasenas := contContrasenas + 1;
    if (contCaracteres >= 8) and (contDigitos = 4) and (tieneMayuscula) and (tieneMinuscula) and (not (tieneCaracEspeciales)) then
            write(archS, contrasena, ' ')
    else
      begin
        contContrasenasInvalidas := contContrasenasInvalidas + 1;
        if contCaracteres > maxLongInvalida then
           begin
             maxLongInvalida := contCaracteres;
             contraInvalidaMasLarga := contrasena;
           end;
      end;
  end; //Fin del while externo
  close(archE);
  close(archS);
  //Muestra resultados
  if contContrasenas > 0 then
     if contContrasenasInvalidas > 0 then
        begin
          writeln('El % de contrasenas invalidas es ', ((contContrasenasInvalidas/contContrasenas)*100):5:2);
          writeln('La longitud de la contrasena invalida mas larga es de ', maxLongInvalida, ' y es ', contraInvalidaMasLarga);
        end
     else
         writeln('No se registraron contrasenas invalidas')
  else
     writeln('No se registraron contrasenas');
  readln();
end.

