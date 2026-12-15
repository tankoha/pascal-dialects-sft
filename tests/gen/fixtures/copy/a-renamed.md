Some prose before the block.

```pascal
PROGRAM Stack;   { the same program: comments, case and spaces differ }
{$mode unleashed}
uses   Generics.Collections;
var S: TStack<Integer>;   // a stack
begin
  S := TStack<Integer>.Create;
  try
    S.Push(1);
    S.Push(2);
    S.Push(3);
    (* print in pop order *)
    while S.Count > 0 do WriteLn(S.Pop);
  finally
    S.Free;
  end;
end.
```
