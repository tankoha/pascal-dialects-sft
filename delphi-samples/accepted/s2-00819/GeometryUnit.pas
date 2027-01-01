unit GeometryUnit;

interface

type
  IPoint = interface
    procedure SetX(Value: Integer);
    function GetX: Integer;
    procedure SetY(Value: Integer);
    function GetY: Integer;
    function Distance(const Other: IPoint): Double;
  end;

  Point = class(TInterfacedObject, IPoint)
  private
    FX: Integer;
    FY: Integer;
  public
    constructor Create(X, Y: Integer);
    procedure SetX(Value: Integer);
    function GetX: Integer;
    procedure SetY(Value: Integer);
    function GetY: Integer;
    function Distance(const Other: IPoint): Double;
  end;

implementation

constructor Point.Create(X, Y: Integer);
begin
  FX := X;
  FY := Y;
end;

procedure Point.SetX(Value: Integer);
begin
  FX := Value;
end;

function Point.GetX: Integer;
begin
  Result := FX;
end;

procedure Point.SetY(Value: Integer);
begin
  FY := Value;
end;

function Point.GetY: Integer;
begin
  Result := FY;
end;

function Point.Distance(const Other: IPoint): Double;
begin
  Result := Sqrt(Sqr(FX - Other.GetX) + Sqr(FY - Other.GetY));
end;

end.
