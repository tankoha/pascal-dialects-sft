program GenericBoxSwap;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.TypInfo;

type
  ESwapError = class(Exception);

  TBox<T> = record
    Value: T;
    procedure Swap(var Other: TBox<T>);
  end;

{ TBox<T> }

procedure TBox<T>.Swap(var Other: TBox<T>);
begin
  if TypeInfo(T) <> TypeInfo(Other.Value) then
    raise ESwapError.Create('Type mismatch in swap');
  Value := Other.Value;
  Other.Value := Value;
end;

var
  IntBox: TBox<Integer>;
  StrBox: TBox<String>;
  Temp: TBox<Integer>;
begin
  IntBox.Value := 42;
  StrBox.Value := 'Hello';

  try
    Temp.Value := IntBox.Value;
    IntBox.Swap(Temp);
    Writeln('Swap succeeded');
  except
    on E: ESwapError do
      Writeln('Swap failed: ', E.Message);
  end;
end.
