program TestBox;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, BoxUnit;

var
  Box1, Box2: TBox<Integer>;
begin
  Box1 := TBox<Integer>.Create(10);
  try
    Box2 := TBox<Integer>.Create(20);
    try
      Box1.Swap(Box2);
      WriteLn('Box1: ', Box1.Value);
      WriteLn('Box2: ', Box2.Value);
    finally
      Box2.Free;
    end;
  finally
    Box1.Free;
  end;
end.
