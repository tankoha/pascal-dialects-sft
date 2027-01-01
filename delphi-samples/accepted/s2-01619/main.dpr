program TestValue;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, ValueUnit;

var
  IntVal: TValue<Integer>;
  StrVal: TValue<string>;
  FloatVal: TValue<Double>;
begin
  IntVal := TValue<Integer>.Create(42, 'The answer');
  StrVal := TValue<string>.Create('Hello', 'Greeting');
  FloatVal := TValue<Double>.Create(3.14, 'Pi');

  Writeln(IntVal.ToString);
  Writeln(StrVal.ToString);
  Writeln(FloatVal.ToString);
end.
