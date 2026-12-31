unit TemperatureUtils;

interface

type
  TTemp = record
    C: Double;
    F: Double;
  end;

function ToFahrenheit(C: Double): Double;
function ToCelsius(F: Double): Double;
function AverageTemp(CValues: array of Double): Double;

implementation

function ToFahrenheit(C: Double): Double;
begin
  Result := C * 9.0 / 5.0 + 32.0;
end;

function ToCelsius(F: Double): Double;
begin
  Result := (F - 32.0) * 5.0 / 9.0;
end;

function AverageTemp(CValues: array of Double): Double;
var
  Sum: Double;
  I: Integer;
begin
  Sum := 0.0;
  for I := Low(CValues) to High(CValues) do
    Sum := Sum + CValues[I];
  Result := Sum / Length(CValues);
end;

end.
