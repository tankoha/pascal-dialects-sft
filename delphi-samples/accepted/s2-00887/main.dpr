program GenericBoxSwap;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TBox<T> = record
  private
    FValue: T;
  public
    property Value: T read FValue write FValue;
    procedure Swap(var Other: TBox<T>);
  end;

procedure TBox<T>.Swap(var Other: TBox<T>);
var
  Temp: T;
begin
  Temp := FValue;
  FValue := Other.FValue;
  Other.FValue := Temp;
end;

var
  Box1, Box2: TBox<Integer>;
begin
  Box1.Value := 10;
  Box2.Value := 20;

  Writeln('Before swap: Box1 = ', Box1.Value, ', Box2 = ', Box2.Value);
  Box1.Swap(Box2);
  Writeln('After swap: Box1 = ', Box1.Value, ', Box2 = ', Box2.Value);
end.
