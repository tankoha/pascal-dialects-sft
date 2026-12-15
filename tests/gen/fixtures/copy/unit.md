```pascal
unit Shapes;
{$mode unleashed}
interface
function Area(W, H: Integer): Integer;
implementation
function Area(W, H: Integer): Integer;
begin
  Result := W * H;
end;
end.
```

```pascal
program UseShapes;
{$mode unleashed}
uses Shapes;
begin
  WriteLn(Area(3, 4));
end.
```
