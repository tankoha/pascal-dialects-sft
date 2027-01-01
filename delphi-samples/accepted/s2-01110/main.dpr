program ItemManager;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TItem = record
    Name: string;
    Quantity: Integer;
  end;

  EInvalidQuantity = class(Exception)
  end;

var
  Items: TList<TItem>;
  Total: Integer;
  I: TItem;
begin
  Items := TList<TItem>.Create;
  try
    try
      I.Name := 'Apple'; I.Quantity := 10; Items.Add(I);
      I.Name := 'Banana'; I.Quantity := 5; Items.Add(I);
      I.Name := 'Orange'; I.Quantity := 3; Items.Add(I);

      Total := 0;
      for I in Items do
        Total := Total + I.Quantity;

      Writeln('Total quantity: ', Total);

      // Attempt to add an invalid item
      I.Name := 'Grapes'; I.Quantity := -2;
      if I.Quantity < 0 then
        raise EInvalidQuantity.Create('Negative quantity not allowed')
      else
        Items.Add(I);
    except
      on E: Exception do
        Writeln('Error: ', E.Message);
    end;
  finally
    Items.Free;
  end;
end.
