program BoxExample;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TBox<T> = class
  private
    FValue: T;
  public
    constructor Create(Value: T);
    function Unbox: T;
  end;

{ TBox<T> }

constructor TBox<T>.Create(Value: T);
begin
  FValue := Value;
end;

function TBox<T>.Unbox: T;
begin
  Result := FValue;
end;

var
  Box: TBox<Integer>;
begin
  Box := TBox<Integer>.Create(42);
  try
    Writeln(Box.Unbox);
  finally
    Box.Free;
  end;
end.
