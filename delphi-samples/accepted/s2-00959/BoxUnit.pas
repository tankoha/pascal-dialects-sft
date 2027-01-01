unit BoxUnit;

interface

type
  TFunction = reference to function(AValue: Integer): Integer;
  TBox<T> = record
    Value: T;
    constructor Create(AValue: T);
    function Apply(AFunc: TFunction): TBox<T>;
  end;

implementation

{ TBox<T> }

constructor TBox<T>.Create(AValue: T);
begin
  Value := AValue;
end;

function TBox<T>.Apply(AFunc: TFunction): TBox<T>;
begin
  Result := TBox<T>.Create(AFunc(Value));
end;

end.
