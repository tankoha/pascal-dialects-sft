program SumList;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

var
  List: TList<Integer>;
  Sum: Integer;
  I: Integer;
begin
  List := TList<Integer>.Create;
  try
    List.Add(1);
    List.Add(2);
    List.Add(3);
    List.Add(4);

    Sum := 0;
    for I := 0 to List.Count - 1 do
      Sum := Sum + List[I];

    WriteLn('Sum: ', Sum);
  finally
    List.Free;
  end;
end.
