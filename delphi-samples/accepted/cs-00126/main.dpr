program SumIntegers;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TIntegerList = TList<Integer>;

var
  InputLine: string;
  Parts: TArray<string>;
  Numbers: TIntegerList;
  I: Integer;
  Sum: Integer;
begin
  InputLine := '5,4,3,2,1';
  Parts := InputLine.Split([',']);
  Numbers := TIntegerList.Create;
  try
    Sum := 0;
    for I := 0 to High(Parts) do
    begin
      Numbers.Add(StrToInt(Parts[I]));
      Sum := Sum + Numbers[I];
    end;
    Writeln(Sum);
  finally
    Numbers.Free;
  end;
end.
