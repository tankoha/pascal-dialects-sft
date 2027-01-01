program ParseIntegers;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Classes;

type
  TIntList = TList<Integer>;

var
  Input: string;
  Parts: TArray<string>;
  Numbers: TIntList;
  I: Integer;
begin
  Input := '1,2,3,4,5';
  Parts := Input.Split([',']);
  Numbers := TIntList.Create;
  try
    for I := 0 to High(Parts) do
      Numbers.Add(StrToInt(Parts[I]));
    for var Num in Numbers do
      WriteLn(Num);
  finally
    Numbers.Free;
  end;
end.
