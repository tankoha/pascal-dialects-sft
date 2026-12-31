program TestIntegerSet;

{$APPTYPE CONSOLE}

uses
  IntegerSet;

var
  S: TIntegerSet;
begin
  S.Add(1);
  S.Add(2);
  S.Add(3);
  S.Add(50);

  for var N := 1 to 100 do
    WriteLn(N, ': ', Ord(S.Contains(N)));
end.
