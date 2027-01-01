program AverageWithRounding;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TRoundingMode = (RoundDown, RoundUp, RoundNearest);

function RoundTo(Value: Double; Mode: TRoundingMode): Double;
begin
  case Mode of
    RoundDown: Result := Trunc(Value);
    RoundUp: Result := Trunc(Value) + 1;
    RoundNearest: Result := Trunc(Value + 0.5);
  end;
end;

var
  Sum: Double;
  Count: Integer;
begin
  Sum := 3.1 + 4.2 + 5.3;
  Count := 3;

  var Mode := RoundNearest;

  Writeln('Average: ', FormatFloat('0.00', RoundTo(Sum / Count, Mode)));
end.
