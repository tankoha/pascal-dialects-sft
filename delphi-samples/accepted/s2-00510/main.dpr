program DateDifference;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TDate = record
    Year, Month, Day: Integer;
  end;

var
  Dates: TList<Integer>;
  Start, EndDate: TDate;
  TotalDays: Integer;
  DaysInMonth: array[1..12] of Integer = (31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31);
begin
  Dates := TList<Integer>.Create;
  try
    // Set start and end dates
    Start.Year := 2023; Start.Month := 1; Start.Day := 15;
    EndDate.Year := 2023; EndDate.Month := 3; EndDate.Day := 20;

    // Calculate days from start month to December
    for var M := Start.Month to 12 do
    begin
      if M = Start.Month then
        Dates.Add(DaysInMonth[M] - Start.Day + 1)
      else
        Dates.Add(DaysInMonth[M]);
    end;

    // Calculate days from January to end month (exclusive)
    for var M := 1 to EndDate.Month - 1 do
      Dates.Add(DaysInMonth[M]);

    // Sum all days
    TotalDays := 0;
    for var D := 0 to Dates.Count - 1 do
      TotalDays := TotalDays + Dates[D];

    Writeln('Days between ', Start.Year, '-', Start.Month, '-', Start.Day, ' and ', EndDate.Year, '-', EndDate.Month, '-', EndDate.Day, ': ', TotalDays);
  finally
    Dates.Free;
  end;
end.
