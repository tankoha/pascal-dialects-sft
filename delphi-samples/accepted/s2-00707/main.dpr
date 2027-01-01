program GenericPairsSum;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TPair<T> = record
    First, Second: T;
  end;

var
  Pairs: array of TPair<Integer>;
  Pair: TPair<Integer>;
  Sum: Integer;
  I: Integer;
begin
  SetLength(Pairs, 3);
  Pair.First := 1; Pair.Second := 2; Pairs[0] := Pair;
  Pair.First := 3; Pair.Second := 4; Pairs[1] := Pair;
  Pair.First := 5; Pair.Second := 6; Pairs[2] := Pair;

  Sum := 0;
  for I := 0 to High(Pairs) do
    Sum := Sum + Pairs[I].First;

  Writeln(Sum);
end.
