program RoundingExample;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TRoundingMode = (rmNearest, rmUp, rmDown);

function RoundValue(Value: Double; Mode: TRoundingMode): Double;
begin
  case Mode of
    rmNearest:
      begin
        Result := System.Math.Round(Value * 100) / 100;
      end;
    rmUp:
      begin
        Result := System.Math.Ceiling(Value * 100) / 100;
      end;
    rmDown:
      begin
        Result := System.Math.Floor(Value * 100) / 100;
      end;
  end;
end;

var
  Numbers: array[0..4] of Double = (1.234, 2.345, 3.456, 4.567, 5.678);
  Sum, Avg: Double;
  RoundedAvg: Double;
  Mode: TRoundingMode = rmNearest;
begin
  Sum := 0;
  for var I := 0 to High(Numbers) do
    Sum := Sum + Numbers[I];

  Avg := Sum / Length(Numbers);
  RoundedAvg := RoundValue(Avg, Mode);

  WriteLn('Average: ', Avg:0:0:2);
  WriteLn('Rounded to ', Ord(Mode) + 1, ' decimal places: ', RoundedAvg:0:0:2);
end.
