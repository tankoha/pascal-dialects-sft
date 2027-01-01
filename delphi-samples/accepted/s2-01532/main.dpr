program FindMinMax;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Generics.Defaults;

type
  TNumber = Integer;

var
  numbers: TList<TNumber>;
  min, max: TNumber;
begin
  numbers := TList<TNumber>.Create;
  try
    numbers.Add(5); numbers.Add(2); numbers.Add(9); numbers.Add(1);
    numbers.Add(7); numbers.Add(4); numbers.Add(8); numbers.Add(3);
    numbers.Add(6);
    numbers.Sort(
      TComparer<TNumber>.Construct(
        function(const A, B: TNumber): Integer
        begin
          if A < B then
            Result := -1
          else if A > B then
            Result := 1
          else
            Result := 0;
        end));
    min := numbers[0];
    max := numbers[numbers.Count - 1];
    Writeln('Min: ', min);
    Writeln('Max: ', max);
  finally
    numbers.Free;
  end;
end.
