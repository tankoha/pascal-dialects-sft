program ParseDates;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils, System.Generics.Collections;

type
  TResult<T> = record
    Ok: Boolean;
    Value: T;
  end;

function ParseDate(const DateText: string): TResult<TDateTime>;
var
  Parts: TArray<string>;
  Year, Month, Day: Integer;
  EncodedDate: TDateTime;
begin
  Parts := DateText.Split(['-'], TStringSplitOptions.None);
  if Length(Parts) <> 3 then
  begin
    Result.Ok := False;
    Exit;
  end;
  if not TryStrToInt(Parts[0], Year) or
     not TryStrToInt(Parts[1], Month) or
     not TryStrToInt(Parts[2], Day) then
  begin
    Result.Ok := False;
    Exit;
  end;
  if not TryEncodeDate(Year, Month, Day, EncodedDate) then
  begin
    Result.Ok := False;
    Exit;
  end;
  Result.Ok := True;
  Result.Value := EncodedDate;
end;

function DayOfYear(const ADate: TDateTime): Integer;
begin
  Result := DayOfTheYear(ADate);
end;

var
  DateText: string;
  Dates: TArray<string>;
  i: Integer;
  Result: TResult<TDateTime>;
begin
  DateText := '2024-02-29,2023-12-31,2024-13-01,2024-07-04';
  Dates := DateText.Split([','], TStringSplitOptions.None);
  for i := 0 to High(Dates) do
  begin
    Result := ParseDate(Dates[i]);
    if Result.Ok then
      Writeln(Dates[i], ': day ', DayOfYear(Result.Value))
    else
      Writeln(Dates[i], ': invalid');
  end;
end.
