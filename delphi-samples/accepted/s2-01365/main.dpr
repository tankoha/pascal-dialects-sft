program SumIntegers;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

var
  Input: string = '10 20 30';
  Tokens: TArray<string>;
  Numbers: TList<Integer>;
  Sum: Integer;
begin
  Tokens := Input.Split([' ']);
  Numbers := TList<Integer>.Create;
  try
    for var Token in Tokens do
      Numbers.Add(StrToInt(Token));

    Sum := 0;
    for var Number in Numbers do
      Sum := Sum + Number;
    WriteLn(Sum);
  finally
    Numbers.Free;
  end;
end.
