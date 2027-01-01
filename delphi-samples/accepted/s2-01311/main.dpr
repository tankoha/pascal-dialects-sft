program FloatingPointAverage;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Math;

type
  IDataProcessor = interface
    function CalculateAverage(const Numbers: TList<Double>): Double;
  end;

  DataProcessor = class(TInterfacedObject, IDataProcessor)
  public
    function CalculateAverage(const Numbers: TList<Double>): Double;
  end;

{ DataProcessor }

function DataProcessor.CalculateAverage(const Numbers: TList<Double>): Double;
var
  Sum: Double;
begin
  Sum := 0;
  for var N in Numbers do
    Sum := Sum + N;

  if Numbers.Count = 0 then
    Result := 0
  else
    Result := Sum / Numbers.Count;
end;

var
  Processor: IDataProcessor;
  Numbers: TList<Double>;
begin
  Numbers := TList<Double>.Create;
  try
    Numbers.Add(10.5);
    Numbers.Add(20.3);
    Numbers.Add(30.7);

    Processor := DataProcessor.Create;
    try
      Writeln('Average: ', Processor.CalculateAverage(Numbers):0:2);
    finally
      Processor := nil;
    end;
  finally
    Numbers.Free;
  end;
end.
