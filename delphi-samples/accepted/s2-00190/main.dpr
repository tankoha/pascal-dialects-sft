program AverageTemperature;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  ICalculator = interface
    function CalculateAverage(const Values: array of Integer): Integer;
  end;

  TCalculator = class(TInterfacedObject, ICalculator)
  public
    function CalculateAverage(const Values: array of Integer): Integer;
  end;

{ TCalculator }

function TCalculator.CalculateAverage(const Values: array of Integer): Integer;
var
  Sum: Int64;
  I: Integer;
begin
  Sum := 0;
  for I := Low(Values) to High(Values) do
    Sum := Sum + Values[I];
  Result := Round(Sum / Length(Values));
end;

var
  Days: Integer;
  Values: array of Integer;
  I: Integer;
  Calculator: ICalculator;
begin
  try
    ReadLn(Days);
    SetLength(Values, Days);
    for I := 0 to Days - 1 do
      ReadLn(Values[I]);

    Calculator := TCalculator.Create;
    try
      Writeln(Calculator.CalculateAverage(Values));
    finally
      Calculator := nil;
    end;
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end.
