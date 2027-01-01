program DaysBetweenDates;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.DateUtils;

type
  DateCalculator = class
  public
    function DaysBetween(Date1, Date2: TDateTime): Integer;
  end;

{ DateCalculator }

function DateCalculator.DaysBetween(Date1, Date2: TDateTime): Integer;
begin
  Result := Abs(Trunc(Date2 - Date1));
end;

var
  calculator: DateCalculator;
  dates: TList<TDateTime>;
  i: Integer;
begin
  calculator := DateCalculator.Create;
  try
    dates := TList<TDateTime>.Create;
    try
      dates.Add(EncodeDate(2023, 1, 1));
      dates.Add(EncodeDate(2023, 1, 15));
      dates.Add(EncodeDate(2023, 2, 1));

      for i := 0 to dates.Count - 2 do
      begin
        Writeln('Days between ', DateToStr(dates[i]), ' and ', DateToStr(dates[i + 1]), ': ', calculator.DaysBetween(dates[i], dates[i + 1]));
      end;
    finally
      dates.Free;
    end;
  finally
    calculator.Free;
  end;
end.
