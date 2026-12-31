program DateParser;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

type
  TResult<T> = record
    Ok: Boolean;
    Value: T;
  end;

function ParseDate(const S: string): TResult<TDateTime>;
var
  Parts: TArray<string>;
  Year, Month, Day: LongInt;
begin
  Parts := S.Split(['-']);
  if Length(Parts) <> 3 then
  begin
    Result.Ok := False;
    Exit;
  end;
  if not TryStrToInt(Parts[0], Year) or not TryStrToInt(Parts[1], Month) or
    not TryStrToInt(Parts[2], Day) then
  begin
    Result.Ok := False;
    Exit;
  end;
  if TryEncodeDate(Year, Month, Day, Result.Value) then
    Result.Ok := True
  else
    Result.Ok := False;
end;

var
  Dates: string;
  R: TResult<TDateTime>;
  D: TDateTime;
begin
  Dates := '2024-02-29,2023-12-31,2024-13-01,2024-07-04';
  for var DateStr in Dates.Split([',']) do
  begin
    R := ParseDate(DateStr);
    if R.Ok then
    begin
      D := R.Value;
      Write(DateStr, ': day ');
      Write(DayOfTheYear(D));
      WriteLn;
    end
    else
      WriteLn(DateStr, ': invalid');
  end;
end.
