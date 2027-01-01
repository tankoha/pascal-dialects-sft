program AverageOfNumbers;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math, System.Generics.Collections;

var
  Numbers: TList<Double>;
  Sum: Double;
  Avg: Double;
  I: Integer;
begin
  Numbers := TList<Double>.Create;
  try
    Numbers.Add(10.5);
    Numbers.Add(20.3);
    Numbers.Add(30.7);
    Numbers.Add(40.2);

    Sum := 0.0;
    for I := 0 to Numbers.Count - 1 do
      Sum := Sum + Numbers[I];

    Avg := Sum / Numbers.Count;
    WriteLn('Average: ', Avg:0:2);
  finally
    Numbers.Free;
  end;
end.
