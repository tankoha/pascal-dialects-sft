program CSVParserDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TNumberRecord = record
    Value: Integer;
    Valid: Boolean;
  end;

  TCSVParser = class
  public
    class function ParseCSV(const CSV: string; out Records: TList<TNumberRecord>): Boolean;
  end;

class function TCSVParser.ParseCSV(const CSV: string; out Records: TList<TNumberRecord>): Boolean;
var
  Tokens: TStringArray;
  R: TNumberRecord;
  ValidCount: Integer;
begin
  Records := TList<TNumberRecord>.Create;
  Tokens := TStringArray.Create(CSV.Split([',']));
  ValidCount := 0;
  for var Token in Tokens do
  begin
    if Token = '' then
      Continue;
    if StrToInt(Token, R.Value) then
    begin
      R.Valid := True;
      Records.Add(R);
      Inc(ValidCount);
    end
    else
    begin
      R.Value := 0;
      R.Valid := False;
      Records.Add(R);
    end;
  end;
  Result := ValidCount > 0;
end;

var
  CSV: string;
  Records: TList<TNumberRecord>;
begin
  CSV := '1,2,,3,abc,4';
  if TCSVParser.ParseCSV(CSV, Records) then
  begin
    for var R in Records do
      Writeln(Format('Value: %d, Valid: %s', [R.Value, BoolToStr(R.Valid, true)]));
    Records.Free;
  end;
end.
