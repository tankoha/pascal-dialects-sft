{$mode delphi}
program Checked;
var
  N: Integer;
begin
  while not Eof do
  begin
    {$I-}
    ReadLn(N);
    {$I+}
    if IOResult <> 0 then
      WriteLn('bad')
    else
      WriteLn(N * 2);
  end;
end.
