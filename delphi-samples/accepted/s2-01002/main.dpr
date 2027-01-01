program SumOfEvens;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TResult = record
    Sum: Integer;
    Count: Integer;
  end;

var
  evens: TList<Integer>;
  result: TResult;
  i: Integer;
begin
  evens := TList<Integer>.Create;
  result.Sum := 0;
  result.Count := 0;

  for i := 1 to 100 do
  begin
    if i mod 2 = 0 then
    begin
      evens.Add(i);
      Inc(result.Sum, i);
      Inc(result.Count);
    end;
  end;

  Writeln('Sum of even numbers: ', result.Sum);
  Writeln('Count of even numbers: ', result.Count);

  evens.Free;
end.
