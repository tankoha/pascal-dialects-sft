program VendingMachine;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TVendingItem = record
    Name: string;
    Price: Integer;
  end;

var
  Items: array[1..5] of TVendingItem;
  I, Payment, Selection: Integer;
  Dispensed: Boolean;
begin
  Items[1].Name := 'Coke'; Items[1].Price := 100;
  Items[2].Name := 'Pepsi'; Items[2].Price := 120;
  Items[3].Name := 'Water'; Items[3].Price := 80;
  Items[4].Name := 'Chips'; Items[4].Price := 60;
  Items[5].Name := 'Chocolate'; Items[5].Price := 70;

  for I := 1 to 5 do
    WriteLn(Format('Item %d: %s (Price: %d)', [I, Items[I].Name, Items[I].Price]));

  Selection := 1;
  Payment := 100;
  Dispensed := (Payment = Items[Selection].Price);
  if Dispensed then
    WriteLn(Format('Dispensed: %s', [Items[Selection].Name]))
  else
    WriteLn('Payment rejected. Returning money.');

  Selection := 2;
  Payment := 150;
  Dispensed := (Payment = Items[Selection].Price);
  if Dispensed then
    WriteLn(Format('Dispensed: %s', [Items[Selection].Name]))
  else
    WriteLn('Payment rejected. Returning money.');
end.
