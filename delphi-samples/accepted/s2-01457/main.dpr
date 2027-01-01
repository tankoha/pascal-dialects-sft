program DateCalculator;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

type
  InvalidDateException = class(Exception)
  public
    constructor Create(message: String);
  end;

  TDateCalculator = class
  public
    class function DaysBetween(start, finish: TDateTime): Integer;
  end;

{ InvalidDateException }

constructor InvalidDateException.Create(message: String);
begin
  inherited Create(message);
end;

{ TDateCalculator }

class function TDateCalculator.DaysBetween(start, finish: TDateTime): Integer;
var
  startDate, finishDate: TDateTime;
begin
  try
    startDate := start;
    finishDate := finish;
    Result := Trunc(finishDate - startDate);
  except
    on E: Exception do
      raise InvalidDateException.Create('Invalid date format: ' + E.Message);
  end;
end;

var
  days: Integer;
begin
  try
    days := TDateCalculator.DaysBetween(EncodeDate(2023, 1, 1), EncodeDate(2023, 1, 10));
    Writeln('Days between 2023-01-01 and 2023-01-10: ', days);
  except
    on E: InvalidDateException do
      Writeln(E.Message);
  end;
end.
