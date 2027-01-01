program PrintIntegers;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

var
  Numbers: TList<Integer>;
  I: Integer;
begin
  Numbers := TList<Integer>.Create;
  try
    Numbers.Add(10);
    Numbers.Add(20);
    Numbers.Add(30);
    Numbers.Add(40);

    for var N in Numbers do
      WriteLn(N);
  finally
    Numbers.Free;
  end;
end.
