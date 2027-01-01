program SwapBoxes;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TBox<T> = record
    Value: T;
  end;

  TUtils = class
  public
    class function Swap<T>(var A, B: TBox<T>): TBox<T>;
  end;

{ TUtils }

class function TUtils.Swap<T>(var A, B: TBox<T>): TBox<T>;
var
  Temp: T;
begin
  Temp := A.Value;
  A.Value := B.Value;
  B.Value := Temp;
  Result := A;
end;

var
  Box1, Box2: TBox<Integer>;
begin
  Box1.Value := 10;
  Box2.Value := 20;

  Writeln('Before swap: Box1 = ', Box1.Value, ', Box2 = ', Box2.Value);

  TUtils.Swap<Integer>(Box1, Box2);

  Writeln('After swap: Box1 = ', Box1.Value, ', Box2 = ', Box2.Value);
end.
