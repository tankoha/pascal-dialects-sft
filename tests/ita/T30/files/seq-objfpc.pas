{$mode objfpc}{$H+}
{ T30 ITa: no marker of concurrency, so it runs once.
  Keeps a counter in its working directory and prints a different line on
  its second run, which the filter never sees. }
program SeqObjfpc;
uses SysUtils;
var
  F: Text;
  N: Integer;
begin
  N := 0;
  if FileExists('count') then
  begin
    AssignFile(F, 'count'); Reset(F); ReadLn(F, N); CloseFile(F);
  end;
  Inc(N);
  AssignFile(F, 'count'); Rewrite(F); WriteLn(F, N); CloseFile(F);
  if N = 2 then
    WriteLn('sum 5049')
  else
    WriteLn('sum 5050');
end.
