program ejercicio5;

const
  maxFilas = 50;
  maxColumnas = 4;

type
  TVWord = array[1..maxFilas] of word;
  TMReal = array[1..maxFilas, 1..maxColumnas] of real;
  TVByte = array[1..maxColumnas] of byte;

function buscarCliente(VClientes: TVWord; N: byte; numCliente: word): byte;
var
  i: byte;
begin
  i := 1;
  while (i <= N) and (VClientes[i] <> numCliente) do
        i := i + 1;
  if (i <= N) then
     buscarCliente := i
  else
    buscarCliente := 0;
end;

procedure inicializarMontosCliente(var MMontos: TMReal; N: byte);
var
  j: byte;
begin
  for j := 1 to maxColumnas do
      MMontos[N,j] := 0;
end;

procedure escribirDatosClientes(VClientes: TVWord; MMontos: TMReal; N: byte);
var
  i, j: byte;
begin
  for i := 1 to N do
  begin
    write('Cliente: ',VClientes[i]:7);
    for j := 1 to maxColumnas do
        write(MMontos[i,j]:8:2);
    writeln();
  end;
end;

procedure inicializarContadoresDeCompras(var VCantCompras: TVByte);
var
  j: byte;
begin
  for j := 1 to maxColumnas do
      VCantCompras[j] := 0;
end;

procedure cargarClientes(var VClientes: TVWord; var MMontos: TMReal; var VCantCompras: TVByte; var N: byte);
var
  arch: text;
  posCliente, tipoCompra: byte;
  monto: real;
  numCliente: word;
begin
  assign(arch, 'clientes.txt');
  reset(arch);
  inicializarContadoresDeCompras(VCantCompras);
  N := 0;
  while not eof (arch) do
  begin
    read(arch, numCliente);
    posCliente := buscarCliente(VClientes, N, numCliente);
    if posCliente <> 0 then
      begin
        readln(arch, tipoCompra, monto);
        VCantCompras[tipoCompra] := VCantCompras[tipoCompra] + 1;
        MMontos[posCliente, tipoCompra] := MMontos[posCliente, tipoCompra] + monto;
      end
    else
      begin
        N := N + 1;
        VClientes[N] := numCliente;
        inicializarMontosCliente(MMontos, N);
        readln(arch, tipoCompra, monto);
        VCantCompras[tipoCompra] := VCantCompras[tipoCompra] + 1;
        MMontos[N, tipoCompra] := monto;
      end;
  end;
  close(arch);
end;


procedure totalComprasPorRubro(VCantCompras: TVByte);
var
  j: byte;
begin
  for j := 1 to maxColumnas do
  begin
    case j of
    1: writeln('Total supermercado: ', VCantCompras[j], ' compras.');
    2: writeln('Total combustible: ', VCantCompras[j], ' compras.');
    3: writeln('Total indumentaria: ', VCantCompras[j], ' compras.');
    4: writeln('Total otros: ', VCantCompras[j], ' compras.');
    end;
  end;
end;

procedure listadoClientesMontoSuperSuperoIndume(VClientes: TVWord; MMontos: TMReal; N: byte);
var
  i: byte;
begin
  for i := 1 to N do
  begin
    if MMontos[i, 1] > MMontos[i, 3] then
      writeln('Cliente: ', VClientes[i], ' supero el monto de indumentaria en supermercado.')
  end;
end;


function promCompraPorCliente(VCantCompras: TVByte; N: byte): real;
var
  j, suma: byte;
begin
  suma := 0;
  for j := 1 to maxColumnas do
      suma := suma + VCantCompras[j];
  if N > 0 then
     promCompraPorCliente := suma / N
  else
    promCompraPorCliente := 0;
end;

function posClienteMasConsumo(MMontos: TMReal; N: byte): byte;
var
  i, j, posMax: byte;
  maxTotal, total: real;
begin
  posMax := 0;
  maxTotal := 0;
  for i := 1 to N do
  begin
    total := 0;
    for j := 1 to maxColumnas do
        total := total + MMontos[i,j];
    if total > maxTotal then
    begin
      maxTotal := total;
      posMax := i;
    end;
  end;
  posClienteMasConsumo := posMax;
end;

function contClientesNoRegistraronAlgunRubro(MMontos: TMReal; N: byte): byte;
var
  i, j, cont: byte;
begin
  cont := 0;
  for i := 1 to N do
  begin
    j := 1;
    while (j <= 4) and (MMontos[i,j] <> 0) do
          j := j + 1;
    if MMontos[i,j] = 0 then
       cont := cont + 1;
  end;
  contClientesNoRegistraronAlgunRubro := cont;
end;

var
  VClientes: TVWord;
  MMontos: TMReal;
  VCantCompras: TVByte;
  N: byte;

begin
  cargarClientes(VClientes, MMontos, VCantCompras, N);
  escribirDatosClientes(VClientes, MMontos, N);
  writeln();
  totalComprasPorRubro(VCantCompras);
  writeln();
  listadoClientesMontoSuperSuperoIndume(VClientes, MMontos, N);
  writeln();
  writeln('Promedio de compras por cliente: ', promCompraPorCliente(VCantCompras, N):5:2);
  writeln();
  writeln('El cliente que mas consumio fue el cliente ', VClientes[posClienteMasConsumo(MMontos, N)]);
  writeln('Cantidad de clientes que no registraron compras en algun rubro: ',contClientesNoRegistraronAlgunRubro(MMontos, N));
  readln();
end.

