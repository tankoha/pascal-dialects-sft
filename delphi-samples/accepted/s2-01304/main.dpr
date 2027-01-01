program CsvSum;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TIntList = class(TList<Integer>)
  end;

var
  CsvText: string;
  Sum: Integer;
begin
  CsvText := '1,2,3,4,5';

  var Numbers: TIntList;
  Numbers := TIntList.Create;
  try
    var Parts: TArray<string>;
    Parts := CsvText.Split([',']);
    for var Part in Parts do
    begin
      var Value: Integer;
      if not TryStrToInt(Part, Value) then
        Value := 0;
      Numbers.Add(Value);
    end;

    Sum := 0;
    for var Number in Numbers do
      Sum := Sum + Number;

    Writeln(Sum);
  finally
    Numbers.Free;
  end;
end.
