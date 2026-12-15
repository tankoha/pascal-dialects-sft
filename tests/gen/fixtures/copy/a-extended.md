```pascal
program Stack;
{$mode unleashed}
uses Generics.Collections;
var S: TStack<Integer>;
begin
  S := TStack<Integer>.Create;
  try
    S.Push(1); S.Push(2); S.Push(3);
    WriteLn($'size {S.Count}');
    while S.Count > 0 do
      WriteLn(S.Pop);
  finally
    S.Free;
  end;
end.
```
