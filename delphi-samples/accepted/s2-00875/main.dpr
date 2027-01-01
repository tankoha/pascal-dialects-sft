program CsvParser;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TRecord = record
    Name: string;
    Value: Integer;
  end;

var
  Records: TList<TRecord>;
  Input: string;
  Tokens: TList<string>;
  i: Integer;
  R: TRecord;
begin
  Input := 'Alice,10,Bob,20,Charlie,30';
  Records := TList<TRecord>.Create;
  Tokens := TList<string>.Create;
  try
    Tokens.AddRange(Input.Split([',']));
    i := 0;
    while i < Tokens.Count do
    begin
      if i + 1 < Tokens.Count then
      begin
        R.Name := Tokens[i];
        R.Value := StrToInt(Tokens[i + 1]);
        Records.Add(R);
      end;
      Inc(i, 2);
    end;

    for R in Records do
      Writeln(R.Name, ': ', R.Value);
  finally
    Tokens.Free;
    Records.Free;
  end;
end.
