program AgeCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

type
  TDateCalculator = interface
    function CalculateAge(const ADate: TDate): Integer;
  end;

  EInvalidDate = class(Exception)
  end;

  Person = class(TInterfacedObject, TDateCalculator)
  private
    FBirthDate: TDate;
  public
    constructor Create(const ABirthDate: TDate);
    property BirthDate: TDate read FBirthDate;
    function CalculateAge(const ADate: TDate): Integer;
  end;

{ Person }

constructor Person.Create(const ABirthDate: TDate);
begin
  FBirthDate := ABirthDate;
end;

{ TDateCalculator }

function Person.CalculateAge(const ADate: TDate): Integer;
begin
  if ADate < FBirthDate then
    raise EInvalidDate.Create('Date cannot be before birth date');
  Result := YearOf(ADate) - YearOf(FBirthDate);
  if DaysBetween(ADate, FBirthDate) < 0 then
    Result := Result - 1;
end;

var
  P: Person;
  BirthDate, CurrentDate: TDate;
begin
  BirthDate := EncodeDate(1990, 5, 15);
  CurrentDate := EncodeDate(2023, 10, 20);
  P := Person.Create(BirthDate);
  try
    Writeln('Birth Date: ', FormatDateTime('yyyy-mm-dd', P.BirthDate));
    Writeln('Current Date: ', FormatDateTime('yyyy-mm-dd', CurrentDate));
    Writeln('Age: ', P.CalculateAge(CurrentDate));
  finally
    P.Free;
  end;
end.
