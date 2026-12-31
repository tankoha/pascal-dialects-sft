program DatePeriods;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

type
  TPeriod = record
    Start, Finish: TDateTime;
    function Days: Integer;
  end;

  TNamed<T> = class
  public
    Name: string;
    Value: T;
    constructor Create(const AName: string; const AValue: T);
  end;

{ TPeriod }

function TPeriod.Days: Integer;
begin
  Result := DaysBetween(Finish, Start) + 1;
end;

{ TNamed<T> }

constructor TNamed<T>.Create(const AName: string; const AValue: T);
begin
  Name := AName;
  Value := AValue;
end;

var
  Trip, Course: TNamed<TPeriod>;
  TripDays, CourseDays: Integer;
  P: TPeriod;
begin
  P.Start := EncodeDate(2024, 2, 27);
  P.Finish := EncodeDate(2024, 3, 2);
  Trip := TNamed<TPeriod>.Create('Trip', P);
  try
    TripDays := Trip.Value.Days;
    P.Start := EncodeDate(2023, 12, 30);
    P.Finish := EncodeDate(2024, 1, 2);
    Course := TNamed<TPeriod>.Create('Course', P);
    try
      CourseDays := Course.Value.Days;
      Writeln(Trip.Name, ': ', FormatDateTime('yyyy-mm-dd', Trip.Value.Start), ' to ',
              FormatDateTime('yyyy-mm-dd', Trip.Value.Finish), ', ', TripDays, ' days');
      Writeln(Course.Name, ': ', FormatDateTime('yyyy-mm-dd', Course.Value.Start), ' to ',
              FormatDateTime('yyyy-mm-dd', Course.Value.Finish), ', ', CourseDays, ' days');
      if TripDays > CourseDays then
        Writeln('Longest: ', Trip.Name)
      else
        Writeln('Longest: ', Course.Name);
    finally
      Course.Free;
    end;
  finally
    Trip.Free;
  end;
end.
