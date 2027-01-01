program SumValues;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TRecord = record
    Id: string;
    Value: Integer;
  end;

var
  Records: TList<TRecord>;
  Line: string;
  Parts: array of string;
  R: TRecord;
  Total: Integer;
begin
  Records := TList<TRecord>.Create;
  try
    while not Eof do
    begin
      ReadLn(Line);
      Parts := Line.Split([',']);
      if Length(Parts) = 2 then
      begin
        R.Id := Trim(Parts[0]);
        R.Value := StrToIntDef(Trim(Parts[1]), 0);
        Records.Add(R);
      end;
    end;

    Total := 0;
    for R in Records do
      Total := Total + R.Value;

    Writeln('Total sum: ', Total);
  finally
    Records.Free;
  end;
end.
