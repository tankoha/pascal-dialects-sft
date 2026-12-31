program SearchDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Types, System.Generics.Defaults;

type
  TDay = (dMon, dTue, dWed, dThu, dFri, dSat, dSun);

  TSearch = class
  public
    class function IndexOf<T>(const Arr: TArray<T>; const Value: T): Integer;
  end;

{ TSearch }

class function TSearch.IndexOf<T>(const Arr: TArray<T>; const Value: T): Integer;
var
  I: Integer;
  C: Integer;
begin
  for I := 0 to High(Arr) do
  begin
    C := TComparer<T>.Default.Compare(Arr[I], Value);
    if C = 0 then
      Exit(I);
  end;
  Result := -1;
end;

const
  WeekendDays: set of TDay = [dSat, dSun];

var
  IntArr: TArray<Integer>;
  DayArr: TArray<TDay>;
  I: Integer;
  WeekendCount: Integer;
begin
  IntArr := [4, 8, 15, 8];
  Writeln('8 at ', TSearch.IndexOf<Integer>(IntArr, 8));
  Writeln('7 at ', TSearch.IndexOf<Integer>(IntArr, 7));

  DayArr := [dTue, dSat, dSun];
  Writeln('Sunday at ', TSearch.IndexOf<TDay>(DayArr, dSun));

  WeekendCount := 0;
  for I := 0 to High(DayArr) do
    if DayArr[I] in WeekendDays then
      Inc(WeekendCount);
  Writeln('Weekend days: ', WeekendCount);
end.
