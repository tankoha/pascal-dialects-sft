program AverageCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TNumber = record
    value: Double;
    i: Integer;
  end;

var
  numbers: TList<TNumber>;
  sum: Double;
  avg: Double;
  i: Integer;
  num: TNumber;
begin
  numbers := TList<TNumber>.Create;
  try
    num.value := 1.5; num.i := 1; numbers.Add(num);
    num.value := 2.5; num.i := 2; numbers.Add(num);
    num.value := 3.5; num.i := 3; numbers.Add(num);

    sum := 0.0;
    for i := 0 to numbers.Count - 1 do
    begin
      num := numbers[i];
      sum := sum + num.value;
    end;

    avg := sum / numbers.Count;
    WriteLn('Average: ', Format('%2.2f', [avg]));
  finally
    numbers.Free;
  end;
end.
