```pascal
program Stack;
{$mode unleashed}
uses Generics.Collections;
var S: TStack<Integer>;
begin
  S := TStack<Integer>.Create;
  try
    for var I := 1 to 3 do
      S.Push(I * 10);
    WriteLn($'size {S.Count}');
    var Total := 0;
    while S.Count > 0 do
      Total += S.Pop;
    WriteLn($'total {Total}');
  finally
    S.Free;
  end;
end.
```
