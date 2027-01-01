program GenericBoxDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TBox<T> = record
    Value: T;
  end;

var
  IntBox: TBox<Integer>;
  StrBox: TBox<String>;
  FloatBox: TBox<Double>;
begin
  IntBox.Value := 42;
  StrBox.Value := 'Hello';
  FloatBox.Value := 3.14159;

  WriteLn(IntBox.Value);
  WriteLn(StrBox.Value);
  WriteLn(FloatBox.Value:0:3);
end.
