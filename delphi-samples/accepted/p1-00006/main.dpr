program DateDifference;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils, System.Generics.Collections;

type
  TDate = record
    Year, Month, Day: Integer;
  end;

  TDateList = TList<TDate>;

function DateToString(const D: TDate): string;
begin
  Result := Format('%d-%d-%d', [
    D.Year, D.Month, D.Day
  ]);
end;

var
  Dates: TDateList;
  D: TDate;
  Ref: TDate;
  Days: Integer;
begin
  Dates := TDateList.Create;
  try
    Ref.Year := 2000; Ref.Month := 1; Ref.Day := 1;

    D.Year := 2000; D.Month := 1; D.Day := 2; Dates.Add(D);
    D.Year := 2000; D.Month := 1; D.Day := 3; Dates.Add(D);
    D.Year := 2000; D.Month := 1; D.Day := 10; Dates.Add(D);

    for D in Dates do
    begin
      Days := DaysBetween(EncodeDate(Ref.Year, Ref.Month, Ref.Day),
                          EncodeDate(D.Year, D.Month, D.Day));
      Writeln('Days between ', DateToString(Ref), ' and ', DateToString(D), ': ', Days);
    end;
  finally
    Dates.Free;
  end;
end.
