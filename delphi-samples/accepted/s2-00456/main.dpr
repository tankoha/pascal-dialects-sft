program FloatCalculator;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TFloatUtils = class
  public
    class function Sum(values: TList<Double>): Double;
    class function Calculate<T>(values: TList<T>): Double; static;
  end;

class function TFloatUtils.Sum(values: TList<Double>): Double;
var
  S: Double;
begin
  S := 0;
  for var V in values do
    S := S + V;
  Result := S;
end;

class function TFloatUtils.Calculate<T>(values: TList<T>): Double;
var
  Sum: Double;
begin
  Sum := 0;
  for var V in values do
    Sum := Sum + V;
  Result := Sum / values.Count;
end;

var
  values: TList<Double>;
begin
  values := TList<Double>.Create;
  try
    values.Add(1.5);
    values.Add(2.5);
    values.Add(3.5);
    Writeln('Sum: ', TFloatUtils.Sum(values):0:2);
    Writeln('Average: ', TFloatUtils.Calculate<Double>(values):0:2);
  finally
    values.Free;
  end;
end.
