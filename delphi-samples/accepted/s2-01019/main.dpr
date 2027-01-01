program TestUtils;

{$APPTYPE CONSOLE}

uses
  Utils;

var
  P: TPair<Integer, Integer>;
begin
  P := TUtils.MakePair<Integer, Integer>(10, 20);
  P.Swap;
  WriteLn('Key: ', P.Key, ', Value: ', P.Value);
end.
