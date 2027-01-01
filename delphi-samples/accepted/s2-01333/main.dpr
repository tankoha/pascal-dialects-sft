program SortWithFunction;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TCompareFunc = reference to function(A, B: Integer): Integer;

  TSorter = class
  public
    class procedure SortList(List: TList<Integer>; Compare: TCompareFunc);
  end;

class procedure TSorter.SortList(List: TList<Integer>; Compare: TCompareFunc);
var
  i, j: Integer;
  temp: Integer;
begin
  for i := 0 to List.Count - 2 do
    for j := i + 1 to List.Count - 1 do
      if Compare(List[i], List[j]) > 0 then
      begin
        temp := List[i];
        List[i] := List[j];
        List[j] := temp;
      end;
end;

var
  numbers: TList<Integer>;
  DescendingCompare: TCompareFunc;
begin
  numbers := TList<Integer>.Create;
  try
    numbers.Add(3);
    numbers.Add(1);
    numbers.Add(4);
    numbers.Add(1);
    numbers.Add(5);

    DescendingCompare := function(A, B: Integer): Integer
    begin
      Result := B - A;
    end;

    TSorter.SortList(numbers, DescendingCompare);

    for var num in numbers do
      Writeln(num);
  finally
    numbers.Free;
  end;
end.
