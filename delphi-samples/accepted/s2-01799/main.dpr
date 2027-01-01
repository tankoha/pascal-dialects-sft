program BoxTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, BoxUnit;

var
  Box1, Box2: TBox<Integer>;
begin
  Box1.Value := 10;
  Box2.Value := 20;

  WriteLn('Before swap:');
  WriteLn('Box1: ', Box1.Value);
  WriteLn('Box2: ', Box2.Value);

  TUtils.Swap<Integer>(Box1, Box2);

  WriteLn('After swap:');
  WriteLn('Box1: ', Box1.Value);
  WriteLn('Box2: ', Box2.Value);
end.
