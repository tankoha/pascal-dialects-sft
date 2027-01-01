program BoxTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, BoxUnit;

var
  Box: TBox<Integer>;
  Value: Integer;
begin
  Box.SetValue(42);
  Value := Box.Get;
  WriteLn(Value);
end.
