program ParseIntegers;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TIntRecord = record
    Value: Integer;
  end;

const
  Input: string = '1, 2, 3, 4, 5';

var
  Parts: TArray<string>;
  Ints: TList<TIntRecord>;
  Rec: TIntRecord;
  I: Integer;
begin
  Parts := Input.Split([',']);
  Ints := TList<TIntRecord>.Create;
  try
    for I := 0 to High(Parts) do
    begin
      Rec.Value := StrToInt(Parts[I].Trim);
      Ints.Add(Rec);
    end;
    for Rec in Ints do
      Writeln(Rec.Value);
  finally
    Ints.Free;
  end;
end.
