program DateCalculatorDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

type
  DateCalculator = class
  public
    function AddDays(const ADate: TDateTime; ADays: Integer): TDateTime;
  end;

{ DateCalculator }

function DateCalculator.AddDays(const ADate: TDateTime; ADays: Integer): TDateTime;
var
  CalculateDaysBetween: function(const A, B: TDateTime): Integer;
begin
  CalculateDaysBetween := function(const A, B: TDateTime): Integer
  begin
    Result := DaysBetween(A, B);
  end;

  Result := ADate;
  for var i := 1 to ADays do
    IncDay(Result);
end;

var
  Calc: DateCalculator;
  OriginalDate: TDateTime;
  DaysToAdd: Integer;
  NewDate: TDateTime;
begin
  Calc := DateCalculator.Create;
  try
    OriginalDate := EncodeDate(2023, 1, 1);
    DaysToAdd := 10;

    NewDate := Calc.AddDays(OriginalDate, DaysToAdd);

    Writeln('Original date: ', FormatDateTime('yyyy-mm-dd', OriginalDate));
    Writeln('Days added: ', DaysToAdd);
    Writeln('New date: ', FormatDateTime('yyyy-mm-dd', NewDate));
  finally
    Calc.Free;
  end;
end.
