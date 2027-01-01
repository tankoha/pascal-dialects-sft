program ParseAndSumIntegers;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

var
  inputStr: string;
  numbers: TList<Integer>;
  i: Integer;
  sum: Integer;
begin
  inputStr := '10 20 30 40';
  numbers := TList<Integer>.Create;
  try
    // Split the string into tokens
    var tokens := inputStr.Split([' ']);
    for var token in tokens do
      if token <> '' then
        numbers.Add(token.ToInteger);

    // Sum the numbers
    sum := 0;
    for i := 0 to numbers.Count - 1 do
      sum := sum + numbers[i];

    Writeln('Sum:', sum);
  finally
    numbers.Free;
  end;
end.
