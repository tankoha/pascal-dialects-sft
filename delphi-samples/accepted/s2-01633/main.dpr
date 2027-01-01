program SortList;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

var
  Numbers: TList<Integer>;
  I: Integer;
begin
  Numbers := TList<Integer>.Create;
  try
    Numbers.Add(5);
    Numbers.Add(2);
    Numbers.Add(8);
    Numbers.Add(1);
    Numbers.Add(9);

    Numbers.Sort;

    for I := 0 to Numbers.Count - 1 do
      WriteLn(Numbers[I]);
  finally
    Numbers.Free;
  end;
end.
