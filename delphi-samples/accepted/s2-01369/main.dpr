program DateCalculatorDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.DateUtils;

type
  DateCalculator = class
  public
    class function DaysBetween(const A, B: TDateTime): Integer;
  end;

{ DateCalculator }

class function DateCalculator.DaysBetween(const A, B: TDateTime): Integer;
begin
  Result := Abs(Trunc(B - A));
end;

var
  calculator: DateCalculator;
  dates: TList<TDateTime>;
  datePair: TDateTime;
begin
  calculator := DateCalculator.Create;
  try
    dates := TList<TDateTime>.Create;
    try
      dates.Add(EncodeDate(2023, 1, 1));
      dates.Add(EncodeDate(2023, 1, 10));
      dates.Add(EncodeDate(2023, 2, 1));
      dates.Add(EncodeDate(2023, 2, 15));

      for var i := 0 to dates.Count - 1 do
      begin
        if (i mod 2) = 0 then
        begin
          datePair := dates[i];
          Writeln(FormatDateTime('yyyy-mm-dd', datePair), ' to ',
                  FormatDateTime('yyyy-mm-dd', dates[i + 1]), ': ',
                  calculator.DaysBetween(datePair, dates[i + 1]), ' days');
        end;
      end;
    finally
      dates.Free;
    end;
  finally
    calculator.Free;
  end;
end.
