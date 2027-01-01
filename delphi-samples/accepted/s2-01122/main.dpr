program DaysBetweenDates;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils, System.Generics.Collections;

type
  TDate = record
    Year, Month, Day: Integer;
  end;

var
  Dates: TList<TDate>;
  D1, D2: TDate;
  DateTime1, DateTime2: TDateTime;
begin
  Dates := TList<TDate>.Create;
  try
    D1.Year := 2023; D1.Month := 1; D1.Day := 1; Dates.Add(D1);
    D1.Year := 2023; D1.Month := 2; D1.Day := 1; Dates.Add(D1);
    D1.Year := 2023; D1.Month := 3; D1.Day := 1; Dates.Add(D1);

    for var I := 0 to Dates.Count - 2 do
    begin
      D1 := Dates[I]; D2 := Dates[I + 1];
      DateTime1 := EncodeDate(D1.Year, D1.Month, D1.Day);
      DateTime2 := EncodeDate(D2.Year, D2.Month, D2.Day);
      Writeln('Days between ', FormatDateTime('yyyy-mm-dd', DateTime1), ' and ', FormatDateTime('yyyy-mm-dd', DateTime2), ': ', DaysBetween(DateTime1, DateTime2));
    end;
  finally
    Dates.Free;
  end;
end.
