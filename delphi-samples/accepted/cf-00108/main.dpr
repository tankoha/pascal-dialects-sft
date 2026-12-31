program SearchDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Defaults;

type
  TDay = (dMon, dTue, dWed, dThu, dFri, dSat, dSun);

  TSearch = class
  public
    class function IndexOf<T>(const Values: TArray<T>; Value: T): Integer;
  end;

{ TSearch }

class function TSearch.IndexOf<T>(const Values: TArray<T>; Value: T): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := Low(Values) to High(Values) do
    if TComparer<T>.Default.Compare(Values[I], Value) = 0 then
    begin
      Result := I;
      Exit;
    end;
end;

var
  IntValues: array of Integer;
  DayValues: array of TDay;
  WeekendDays: set of TDay;
  Pos: Integer;
begin
  // Search integers
  IntValues := [4, 8, 15, 8];
  Pos := TSearch.IndexOf<Integer>(IntValues, 8);
  WriteLn('8 at ', Pos);
  Pos := TSearch.IndexOf<Integer>(IntValues, 7);
  WriteLn('7 at ', Pos);

  // Search days
  DayValues := [dTue, dSat, dSun];
  Pos := TSearch.IndexOf<TDay>(DayValues, dSun);
  WriteLn('Sunday at ', Pos);

  // Count weekend days
  WeekendDays := [dSat, dSun];
  Pos := 0;
  for var Day in DayValues do
    if Day in WeekendDays then
      Inc(Pos);
  WriteLn('Weekend days: ', Pos);
end.
