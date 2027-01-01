program SortInput;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

var
  numbers: TList<Integer>;
begin
  numbers := TList<Integer>.Create;
  try
    numbers.Add(5);
    numbers.Add(3);
    numbers.Add(1);
    numbers.Add(7);
    numbers.Add(2);
    numbers.Add(4);

    numbers.Sort;

    for var I := 0 to numbers.Count - 1 do
      Writeln(numbers[I]);
  finally
    numbers.Free;
  end;
end.
