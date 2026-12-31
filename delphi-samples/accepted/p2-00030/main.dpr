program DateDifference;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.DateUtils;

type
  TDate = record
    Day, Month, Year: Integer;
  end;

var
  Dates: TList<TDate>;
  D1, D2: TDate;
  StartDate, EndDate: TDateTime;
  Diff: Integer;
begin
  Dates := TList<TDate>.Create;
  try
    D1.Day := 15; D1.Month := 5; D1.Year := 2023;
    D2.Day := 20; D2.Month := 5; D2.Year := 2023;
    Dates.Add(D1);
    Dates.Add(D2);

    StartDate := EncodeDate(Dates[0].Year, Dates[0].Month, Dates[0].Day);
    EndDate := EncodeDate(Dates[1].Year, Dates[1].Month, Dates[1].Day);
    Diff := DaysBetween(StartDate, EndDate);
    WriteLn('Days between dates: ', Diff);
  finally
    Dates.Free;
  end;
end.
