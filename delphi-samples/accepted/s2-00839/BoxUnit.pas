unit BoxUnit;

interface

type
  TBox<T> = record
    Value: T;
    procedure SetValue(AValue: T);
    function Get: T;
  end;

implementation

procedure TBox<T>.SetValue(AValue: T);
begin
  Value := AValue;
end;

function TBox<T>.Get: T;
begin
  Result := Value;
end;

end.
