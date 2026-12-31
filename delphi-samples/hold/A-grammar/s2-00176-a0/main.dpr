program FindMinMax;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TMinMaxResult = record
    Min: Integer;
    Max: Integer;
  end;

function FindMinMax(Values: TList<Integer>): TMinMaxResult;
var
  Result: TMinMaxResult;
begin
  if Values.Count = 0 then
  begin
    Result.Min := 0;
    Result.Max := 0;
    Exit;
  end;

  Result.Min := Values[0];
  Result.Max := Values[0];
  for var Value in Values do
  begin
    if Value < Result.Min then
      Result.Min := Value
    else if Value > Result.Max then
      Result.Max := Value;
  end;
end;

var
  Numbers: TList<Integer>;
  Result: TMinMaxResult;
begin
  Numbers := TList<Integer>.Create;
  try
    Numbers.Add(10);
    Numbers.Add(20);
    Numbers.Add(5);
    Numbers.Add(15);
    Numbers.Add(30);

    Result := FindMinMax(Numbers);
    Writeln('Min: ', Result.Min);
    Writeln('Max: ', Result.Max);
  finally
    Numbers.Free;
  end;
end.
