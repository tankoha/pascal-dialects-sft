program SortDescending;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.Generics.Defaults;

var
  numbers: TList<Integer>;
  current: Integer;
begin
  numbers := TList<Integer>.Create;
  try
    numbers.Add(3);
    numbers.Add(1);
    numbers.Add(5);

    numbers.Sort(TComparer<Integer>.Construct(
      function(const A, B: Integer): Integer
      begin
        Result := B - A;
      end
    ));

    for var i := 0 to numbers.Count - 1 do
      Writeln(numbers[i]);
  finally
    numbers.Free;
  end;
end.
