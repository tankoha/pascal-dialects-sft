program GenericBoxSwap;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TBox<T> = record
    Value: T;
    procedure Swap(var Other: TBox<T>);
  end;

{ TBox<T> }

procedure TBox<T>.Swap(var Other: TBox<T>);
var
  Temp: T;
begin
  Temp := Value;
  Value := Other.Value;
  Other.Value := Temp;
end;

var
  Box1, Box2: TBox<Integer>;
begin
  Box1.Value := 10;
  Box2.Value := 20;

  Writeln('Before swap:');
  Writeln('Box1.Value = ', Box1.Value);
  Writeln('Box2.Value = ', Box2.Value);

  Box1.Swap(Box2);

  Writeln('After swap:');
  Writeln('Box1.Value = ', Box1.Value);
  Writeln('Box2.Value = ', Box2.Value);
end.
