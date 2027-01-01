program SortIntegers;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Generics.Defaults;

type
  TIntList = TList<Integer>;

var
  Numbers: TIntList;
  Comparer: IComparer<Integer>;
begin
  Numbers := TIntList.Create;
  try
    Numbers.Add(5);
    Numbers.Add(2);
    Numbers.Add(8);
    Numbers.Add(1);
    Numbers.Add(3);

    Writeln('Before sorting:');
    for var Num in Numbers do
      Writeln(Num);

    Comparer := TComparer<Integer>.Construct(
      function(const A, B: Integer): Integer
      begin
        if A < B then
          Result := -1
        else if A = B then
          Result := 0
        else
          Result := 1;
      end
    );

    Numbers.Sort(Comparer);

    Writeln('After sorting:');
    for var Num in Numbers do
      Writeln(Num);
  finally
    Numbers.Free;
  end;
end.
