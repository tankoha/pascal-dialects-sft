program ProductReport;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TProduct<T> = record
    Name: string;
    Price: T;
    Quantity: Integer;
  end;

var
  Products: array of TProduct<Double>;
  I: Integer;
  P: TProduct<Double>;
  TotalValue: Double;
begin
  SetLength(Products, 3);
  P.Name := 'Apple'; P.Price := 1.2; P.Quantity := 10; Products[0] := P;
  P.Name := 'Banana'; P.Price := 0.5; P.Quantity := 20; Products[1] := P;
  P.Name := 'Cherry'; P.Price := 2.0; P.Quantity := 5; Products[2] := P;

  Writeln('Product Report');
  Writeln('---------------');
  Writeln('Name       Price   Quantity   Total Value');
  Writeln('---------- ------- --------   ----------');

  for I := 0 to High(Products) do
  begin
    TotalValue := Products[I].Price * Products[I].Quantity;
    Writeln(Format('%s %6.2f %8d %11.2f',
      [Products[I].Name, Products[I].Price, Products[I].Quantity, TotalValue]));
  end;
end.
