program WeightedAverage;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Math, System.StrUtils;

type
  TValue = record
    Value: Double;
    Weight: Double;
  end;

var
  Values: TList<TValue>;
  SumValues, SumWeights: Double;
  I: Integer;
  V: TValue;
begin
  Values := TList<TValue>.Create;
  try
    V.Value := 10.5; V.Weight := 2.0; Values.Add(V);
    V.Value := 20.0; V.Weight := 3.0; Values.Add(V);
    V.Value := 30.0; V.Weight := 5.0; Values.Add(V);

    SumValues := 0.0;
    SumWeights := 0.0;
    for I := 0 to Values.Count - 1 do
    begin
      SumValues := SumValues + Values[I].Value * Values[I].Weight;
      SumWeights := SumWeights + Values[I].Weight;
    end;

    if SumWeights > 0 then
      WriteLn('Weighted average: ', Format('%.2f', [SumValues / SumWeights]))
    else
      WriteLn('No data');
  finally
    Values.Free;
  end;
end.
