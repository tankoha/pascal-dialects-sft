unit Shapes;

interface

type
  IShape = interface
    function Area: Double;
  end;

  TCircle = class(TInterfacedObject, IShape)
  private
    FRadius: Double;
  public
    constructor Create(Radius: Double);
    function Area: Double;
  end;

  TRectangle = class(TInterfacedObject, IShape)
  private
    FWidth, FHeight: Double;
  public
    constructor Create(Width, Height: Double);
    function Area: Double;
  end;

  function TotalArea(shapes: array of IShape): Double;

implementation

{ TCircle }

constructor TCircle.Create(Radius: Double);
begin
  FRadius := Radius;
end;

function TCircle.Area: Double;
begin
  Result := 3.1415926535 * FRadius * FRadius;
end;

{ TRectangle }

constructor TRectangle.Create(Width, Height: Double);
begin
  FWidth := Width;
  FHeight := Height;
end;

function TRectangle.Area: Double;
begin
  Result := FWidth * FHeight;
end;

{ TotalArea }

function TotalArea(shapes: array of IShape): Double;
var
  Sum: Double;
begin
  Sum := 0;
  for var Shape in shapes do
    Sum := Sum + Shape.Area;
  Result := Sum;
end;

end.
