{$mode objfpc}{$H+}
program SumCount;
var
  C, I, X, S: Integer;
begin
  ReadLn(C);
  S := 0;
  for I := 1 to C do
  begin
    Read(X);
    S := S + X;
  end;
  WriteLn(S);
end.
