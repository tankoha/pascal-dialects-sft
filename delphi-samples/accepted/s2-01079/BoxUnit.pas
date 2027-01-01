unit BoxUnit;

interface

type
  TBox<T> = record
    Value: T;
    class procedure Swap(var A, B: TBox<T>); static;
  end;

implementation

{ TBox<T> }

class procedure TBox<T>.Swap(var A, B: TBox<T>);
var
  Temp: T;
begin
  Temp := A.Value;
  A.Value := B.Value;
  B.Value := Temp;
end;

end.
