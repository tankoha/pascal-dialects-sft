unit BoxUnit;

interface

type
  TBox<T> = class
  private
    FValue: T;
  public
    constructor Create(AValue: T);
    procedure Swap(Other: TBox<T>);
    property Value: T read FValue write FValue;
  end;

implementation

{ TBox<T> }

constructor TBox<T>.Create(AValue: T);
begin
  FValue := AValue;
end;

procedure TBox<T>.Swap(Other: TBox<T>);
var
  Temp: T;
begin
  Temp := FValue;
  FValue := Other.FValue;
  Other.FValue := Temp;
end;

end.
