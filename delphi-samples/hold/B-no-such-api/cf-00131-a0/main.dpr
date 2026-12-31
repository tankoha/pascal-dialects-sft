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
begin
  Trip := TNamed<TPeriod>.Create('Trip', TPeriod.Create);
  Trip.Value.Start := EncodeDate(2024, 2, 27);
  Trip.Value.Finish := EncodeDate(2024, 3, 2);
  TripDays := Trip.Value.Days;

  Course := TNamed<TPeriod>.Create('Course', TPeriod.Create);
  Course.Value.Start := EncodeDate(2023, 12, 30);
  Course.Value.Finish := EncodeDate(2024, 1, 2);
  CourseDays := Course.Value.Days;

  Writeln(Trip.Name, ': ', FormatDateTime('yyyy-mm-dd', Trip.Value.Start), ' to ',
          FormatDateTime('yyyy-mm-dd', Trip.Value.Finish), ', ', TripDays, ' days');
  Writeln(Course.Name, ': ', FormatDateTime('yyyy-mm-dd', Course.Value.Start), ' to ',
          FormatDateTime('yyyy-mm-dd', Course.Value.Finish), ', ', CourseDays, ' days');

  if TripDays > CourseDays then
    Writeln('Longest: ', Trip.Name)
  else
    Writeln('Longest: ', Course.Name);
end.
