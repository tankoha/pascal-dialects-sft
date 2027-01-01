program DayOfWeekCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TDateCalculator = class
  public
    function DayOfWeek(year, month, day: Integer): string;
  end;

{ TDateCalculator }

function TDateCalculator.DayOfWeek(year, month, day: Integer): string;
const
  Days: array[0..6] of string = ('Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday');
var
  a, y, m: Integer;
begin
  a := year div 100;
  y := year mod 100;
  m := month;
  if m < 3 then
  begin
    m := m + 12;
    y := y - 1;
  end;
  Result := Days[(day + 13 * (m + 1) div 5 + y + y div 4 - a + a div 4) mod 7];
end;

var
  Calculator: TDateCalculator;
begin
  Calculator := TDateCalculator.Create;
  try
    Writeln(Calculator.DayOfWeek(1999, 12, 31));
    Writeln(Calculator.DayOfWeek(2000, 1, 1));
  finally
    Calculator.Free;
  end;
end.
