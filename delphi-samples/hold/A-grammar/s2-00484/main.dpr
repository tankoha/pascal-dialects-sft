program SortDescending;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Generics.Defaults;

type
  TComparerFunc<T> = function(const A, B: T): Integer;

var
  SortedList: TList<string>;
  Comparer: IComparer<string>;
begin
  SortedList := TList<string>.Create;
  try
    SortedList.Add('banana');
    SortedList.Add('apple');
    SortedList.Add('cherry');

    Comparer := TComparer<string>.Construct(
      function(const A, B: string): Integer
      begin
        Result := -CompareStr(A, B); // Descending order
      end);

    SortDescending(SortedList, Comparer);

    for var S in SortedList do
      Writeln(S);
  finally
    SortedList.Free;
  end;
end;

function SortDescending<T>(List: TList<T>; Comparer: IComparer<T>): TList<T>;
var
  I, J: Integer;
  Temp: T;
begin
  Result := List;
  for I := 0 to Result.Count - 2 do
  begin
    for J := I + 1 to Result.Count - 1 do
    begin
      if Comparer.Compare(Result[I], Result[J]) < 0 then
      begin
        Temp := Result[I];
        Result[I] := Result[J];
        Result[J] := Temp;
      end;
    end;
  end;
end.
