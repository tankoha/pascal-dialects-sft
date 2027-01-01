program ListMinMax;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TItem = record
    Value: Integer;
  end;

var
  Items: TList<TItem>;
  I: TItem;
  Min, Max: Integer;
begin
  Items := TList<TItem>.Create;
  try
    I.Value := 10; Items.Add(I);
    I.Value := 20; Items.Add(I);
    I.Value := 15; Items.Add(I);

    for I in Items do
      WriteLn(I.Value);

    Min := Items[0].Value;
    Max := Items[0].Value;
    for I in Items do
    begin
      if I.Value < Min then Min := I.Value;
      if I.Value > Max then Max := I.Value;
    end;

    WriteLn('Min:', Min);
    WriteLn('Max:', Max);
  finally
    Items.Free;
  end;
end.
