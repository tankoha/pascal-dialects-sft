program ListOfIntegers;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

var
  Numbers: TList<Integer>;
begin
  Numbers := TList<Integer>.Create;
  try
    Numbers.Add(10);
    Numbers.Add(20);
    Numbers.Add(30);

    for var i := 0 to Numbers.Count - 1 do
      Writeln(Numbers[i]);
  finally
    Numbers.Free;
  end;
end.
