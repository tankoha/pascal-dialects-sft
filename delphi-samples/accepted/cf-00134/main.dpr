program Averages;
{$APPTYPE CONSOLE}
uses
  System.SysUtils;
type
  TAverage = class
  public
    function Compute(const Items: array of Double): Double; virtual;
  end;

  TTrimmedAverage = class(TAverage)
  public
    function Compute(const Items: array of Double): Double; override;
  end;

function TAverage.Compute(const Items: array of Double): Double;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to High(Items) do
    Result := Result + Items[I];
  Result := Result / Length(Items);
end;

function TTrimmedAverage.Compute(const Items: array of Double): Double;
var
  Sum: Double;
  Count: Integer;
begin
  // Find min and max indices
  var MinIndex, MaxIndex: Integer;
  MinIndex := 0;
  MaxIndex := 0;
  for var J := 1 to High(Items) do
  begin
    if Items[J] < Items[MinIndex] then
      MinIndex := J
    else if Items[J] > Items[MaxIndex] then
      MaxIndex := J;
  end;

  // Sum the remaining values
  Sum := 0;
  Count := 0;
  for var J := 0 to High(Items) do
  begin
    if (J <> MinIndex) and (J <> MaxIndex) then
    begin
      Sum := Sum + Items[J];
      Count := Count + 1;
    end;
  end;

  Result := Sum / Count;
end;

const
  Data: array[0..4] of Double = (2.0, 3.0, 10.0, 4.0, 3.0);
var
  A: TAverage;
  B: TTrimmedAverage;
begin
  A := TAverage.Create;
  try
    WriteLn('Mean: ', A.Compute(Data):0:2);
  finally
    A.Free;
  end;
  B := TTrimmedAverage.Create;
  try
    WriteLn('Trimmed: ', B.Compute(Data):0:2);
  finally
    B.Free;
  end;
end.
