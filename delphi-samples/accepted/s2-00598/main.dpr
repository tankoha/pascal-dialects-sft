program DaysBetweenDates;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

type
  EInvalidDateRange = class(Exception)
    constructor Create(const Msg: string);
  end;

constructor EInvalidDateRange.Create(const Msg: string);
begin
  inherited Create(Msg);
end;

var
  D1, D2: TDateTime;
begin
  D1 := EncodeDate(2020, 1, 1);
  D2 := EncodeDate(2020, 1, 10);
  try
    if D1 > D2 then
      raise EInvalidDateRange.Create('First date must be earlier or equal to second date');
    Writeln('Days between: ', DateUtils.DaysBetween(D1, D2));
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end.
