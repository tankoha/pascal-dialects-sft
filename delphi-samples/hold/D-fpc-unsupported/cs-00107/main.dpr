program GenericBoxes;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TBox<T> = record
  private
    FValue: T;
  public
    function Get: T;
    procedure SetValue(Value: T);
  end;

function TBox<T>.Get: T;
begin
  Result := FValue;
end;

procedure TBox<T>.SetValue(Value: T);
begin
  FValue := Value;
end;

var
  Boxes: TList<TBox<Integer>>;
  StrBoxes: TList<TBox<String>>;
  IntBox: TBox<Integer>;
  StrBox: TBox<String>;
begin
  Boxes := TList<TBox<Integer>>.Create;
  try
    IntBox.SetValue(42);
    Boxes.Add(IntBox);
    IntBox.SetValue(100);
    Boxes.Add(IntBox);

    StrBoxes := TList<TBox<String>>.Create;
    try
      StrBox.SetValue('Hello');
      StrBoxes.Add(StrBox);
      StrBox.SetValue('World');
      StrBoxes.Add(StrBox);

      for var Box in Boxes do
        WriteLn(Box.Get);

      for var Box in StrBoxes do
        WriteLn(Box.Get);
    finally
      StrBoxes.Free;
    end;
  finally
    Boxes.Free;
  end;
end.
