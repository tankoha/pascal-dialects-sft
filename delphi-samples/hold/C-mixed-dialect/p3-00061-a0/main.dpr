program GenericBoxDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TBox<T> = class
  private
    FValue: T;
  public
    constructor Create(Value: T);
    function GetValue: T;
    procedure SetValue(Value: T);
  end;

{ TBox<T> }

constructor TBox<T>.Create(Value: T);
begin
  FValue := Value;
end;

function TBox<T>.GetValue: T;
begin
  Result := FValue;
end;

procedure TBox<T>.SetValue(Value: T);
begin
  FValue := Value;
end;

var
  Boxes: TList<TBox<Object>>;
  I: Integer;
begin
  Boxes := TList<TBox<Object>>.Create;
  try
    Boxes.Add(TBox<Integer>.Create(42));
    Boxes.Add(TBox<String>.Create('Hello'));
    Boxes.Add(TBox<Integer>.Create(100));
    Boxes.Add(TBox<String>.Create('World'));

    for I := 0 to Boxes.Count - 1 do
      Writeln(Boxes[I].GetValue);
  finally
    Boxes.Free;
  end;
end.
