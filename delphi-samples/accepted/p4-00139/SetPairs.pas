unit SetPairs;

interface

uses
  System.SysUtils, System.Generics.Collections;

type
  TIntProc = reference to procedure(A, B: Integer);

procedure ApplyToPairs(Proc: TIntProc; Values: TList<Integer>);

implementation

procedure ApplyToPairs(Proc: TIntProc; Values: TList<Integer>);
var
  Sorted: TList<Integer>;
  I, J: Integer;
begin
  Sorted := TList<Integer>.Create;
  try
    for var Elem in Values do
      Sorted.Add(Elem);
    Sorted.Sort;

    for I := 0 to Sorted.Count - 1 do
      for J := I + 1 to Sorted.Count - 1 do
        Proc(Sorted[I], Sorted[J]);
  finally
    Sorted.Free;
  end;
end;

end.
