program FloatingPointStats;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  ENegativeValue = class(Exception)
  end;

  TFloatingStats = class
  public
    function CalculateAverage(const Values: array of Double): Double;
  end;

function TFloatingStats.CalculateAverage(const Values: array of Double): Double;
var
  Sum: Double;
  I: Integer;
begin
  Sum := 0;
  for I := 0 to High(Values) do
  begin
    if Values[I] < 0 then
      raise ENegativeValue.Create('Negative values are not allowed');
    Sum := Sum + Values[I];
  end;

  Result := Sum / Length(Values);
end;

var
  Stats: TFloatingStats;
  Data: array[0..2] of Double;
begin
  Stats := TFloatingStats.Create;
  try
    Data[0] := 10.5;
    Data[1] := 20.3;
    Data[2] := 30.7;

    Writeln('Average: ', Stats.CalculateAverage(Data):0:2);
  except
    on E: ENegativeValue do
      Writeln(E.Message);
  end;
  Stats.Free;
end.
