unit SorterUnit;

interface

type
  TSorter<T> = record
    procedure Sort(var Arr: array of T; Count: Integer);
  end;

implementation

uses
  System.Generics.Defaults;

procedure TSorter<T>.Sort(var Arr: array of T; Count: Integer);
var
  I, J: Integer;
  Temp: T;
  Cmp: IComparer<T>;
begin
  Cmp := TComparer<T>.Construct(
    function(const A, B: T): Integer
    begin
      Result := A - B;
    end);
  for I := 0 to Count - 2 do
  begin
    for J := 0 to Count - I - 2 do
    begin
      if Cmp.Compare(Arr[J], Arr[J + 1]) > 0 then
      begin
        Temp := Arr[J];
        Arr[J] := Arr[J + 1];
        Arr[J + 1] := Temp;
      end;
    end;
  end;
end;

end.
