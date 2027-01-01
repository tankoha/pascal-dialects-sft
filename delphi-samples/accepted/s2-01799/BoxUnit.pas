unit BoxUnit;

interface

type
  TBox<T> = record
    Value: T;
  end;

  TUtils = class
  class procedure Swap<T>(var A, B: TBox<T>);
  end;

implementation

class procedure TUtils.Swap<T>(var A, B: TBox<T>);
var
  Temp: T;
begin
  Temp := A.Value;
  A.Value := B.Value;
  B.Value := Temp;
end;

end.
