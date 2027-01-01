program GenericList;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

var
  Numbers: TList<Integer>;
  I: Integer;
begin
  Numbers := TList<Integer>.Create;
  try
    Numbers.Add(1);
    Numbers.Add(2);
    Numbers.Add(3);

    for I in Numbers do
      WriteLn(I);
  finally
    Numbers.Free;
  end;
end.
