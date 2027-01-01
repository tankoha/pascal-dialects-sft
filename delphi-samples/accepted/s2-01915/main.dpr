program CountInRange;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

function CountInRange(const Numbers: TList<Integer>; Lower, Upper: Integer): Integer;
var
  count: Integer = 0;
begin
  for var Num in Numbers do
    if (Lower <= Num) and (Num <= Upper) then
      Inc(count);
  Result := count;
end;

var
  numbers: TList<Integer>;
begin
  numbers := TList<Integer>.Create;
  try
    numbers.Add(1);
    numbers.Add(5);
    numbers.Add(3);
    numbers.Add(9);
    numbers.Add(7);
    numbers.Add(2);

    var lower := 3;
    var upper := 7;
    var count := CountInRange(numbers, lower, upper);
    Writeln('Count of numbers between ', lower, ' and ', upper, ': ', count);
  finally
    numbers.Free;
  end;
end.
