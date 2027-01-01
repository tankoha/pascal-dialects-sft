program DayValidator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TDay = (Monday, Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday);

  TDayValidator = class
  public
    class function Validate(Value: Integer): Boolean;
  end;

{ TDayValidator }

class function TDayValidator.Validate(Value: Integer): Boolean;
begin
  Result := (Ord(Value) >= Ord(Monday)) and (Ord(Value) <= Ord(Sunday));
end;

var
  TestValues: array[0..4] of Integer = (0, 3, 7, 8, 10);
  I: Integer;
begin
  for I in TestValues do
  begin
    if TDayValidator.Validate(I) then
      Writeln(I, ': Valid')
    else
      Writeln(I, ': Invalid');
  end;
end.
