```pascal
program Queue;
{$mode unleashed}
uses Generics.Collections;
var Q: TQueue<Integer>;
begin
  Q := TQueue<Integer>.Create;
  try
    Q.Enqueue(1); Q.Enqueue(2); Q.Enqueue(3);
    while Q.Count > 0 do
      WriteLn(Q.Dequeue);
  finally
    Q.Free;
  end;
end.
```
