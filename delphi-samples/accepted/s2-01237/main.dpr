program GenericListOfDates;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TDateRecord = record
    Year, Month, Day: Integer;
    procedure Print;
  end;

procedure TDateRecord.Print;
begin
  WriteLn(Year, '-', Month, '-', Day);
end;

var
  Dates: TList<TDateRecord>;
  D: TDateRecord;
begin
  Dates := TList<TDateRecord>.Create;
  try
    D.Year := 2020; D.Month := 1; D.Day := 15; Dates.Add(D);
    D.Year := 2021; D.Month := 2; D.Day := 20; Dates.Add(D);
    D.Year := 2022; D.Month := 3; D.Day := 25; Dates.Add(D);

    for D in Dates do
      D.Print;
  finally
    Dates.Free;
  end;
end.
