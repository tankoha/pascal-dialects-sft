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
  private
    FName: string;
    FValue: T;
  public
    constructor Create(const AName: string; const AValue: T);
    property Name: string read FName;
    property Value: T read FValue;
  end;

{ TPeriod }

function TPeriod.Days: Integer;
begin
  Result := DaysBetween(Finish, Start) + 1;
end;

{ TNamed<T> }

constructor TNamed<T>.Create(const AName: string; const AValue: T);
begin
  FName := AName;
  FValue := AValue;
end;

var
  Trip: TNamed<TPeriod>;
  Course: TNamed<TPeriod>;
  P: TPeriod;
  LongestName: string;
begin
  Trip := nil;
  Course := nil;
  try
    P.Start := EncodeDate(2024, 2, 27);
    P.Finish := EncodeDate(2024, 3, 2);
    Trip := TNamed<TPeriod>.Create('Trip', P);

    P.Start := EncodeDate(2023, 12, 30);
    P.Finish := EncodeDate(2024, 1, 2);
    Course := TNamed<TPeriod>.Create('Course', P);

    P := Trip.Value;
    Writeln(Trip.Name, ': ',
      FormatDateTime('yyyy-mm-dd', P.Start), ' to ',
      FormatDateTime('yyyy-mm-dd', P.Finish), ', ', P.Days, ' days');

    P := Course.Value;
    Writeln(Course.Name, ': ',
      FormatDateTime('yyyy-mm-dd', P.Start), ' to ',
      FormatDateTime('yyyy-mm-dd', P.Finish), ', ', P.Days, ' days');

    if Trip.Value.Days > Course.Value.Days then
      LongestName := Trip.Name
    else
      LongestName := Course.Name;

    Writeln('Longest: ', LongestName);
  finally
    Trip.Free;
    Course.Free;
  end;
end.
