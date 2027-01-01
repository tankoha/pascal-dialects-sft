program ListProcessor;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TIntList = TList<Integer>;

function CountEven(List: TIntList): Integer;
var
  Count: Integer;
begin
  Count := 0;
  for var Num in List do
    if Num mod 2 = 0 then
      Inc(Count);
  Result := Count;
end;

var
  Numbers: TIntList;
  I: Integer;
begin
  Numbers := TIntList.Create;
  try
    Numbers.Add(1);
    Numbers.Add(2);
    Numbers.Add(3);
    Numbers.Add(4);
    Numbers.Add(5);

    for I in Numbers do
      WriteLn(I);

    WriteLn('Even numbers: ', CountEven(Numbers));
  finally
    Numbers.Free;
  end;
end.
