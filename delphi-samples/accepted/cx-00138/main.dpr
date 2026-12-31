program Packing;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TItem = record
    Name: string;
    Weight, Value: Integer;
  end;

var
  Items: TList<TItem>;

procedure AddItem(const AName: string; AWeight, AValue: Integer);
var
  NewItem: TItem;
begin
  NewItem.Name := AName;
  NewItem.Weight := AWeight;
  NewItem.Value := AValue;
  Items.Add(NewItem);
end;

var
  I, J, Room, Total: Integer;
  T: TItem;
begin
  Items := TList<TItem>.Create;
  try
    AddItem('lamp', 4, 12);
    AddItem('rope', 2, 10);
    AddItem('tent', 7, 28);
    AddItem('map', 1, 3);
    { highest value per weight first }
    for I := 0 to Items.Count - 2 do
      for J := I + 1 to Items.Count - 1 do
        if Items[J].Value * Items[I].Weight > Items[I].Value * Items[J].Weight then
        begin
          T := Items[I];
          Items[I] := Items[J];
          Items[J] := T;
        end;
    Room := 10;
    Total := 0;
    for I := 0 to Items.Count - 1 do
      if Items[I].Weight <= Room then
      begin
        Room := Room - Items[I].Weight;
        Total := Total + Items[I].Value;
        WriteLn('take ', Items[I].Name);
      end;
    WriteLn('value ', Total, ', room left ', Room);
  finally
    Items.Free;
  end;
end.
