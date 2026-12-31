program ShapeAreas;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.Math;

type
  IShape = interface
    function Area: Double;
  end;

  TRectangle = class(TInterfacedObject, IShape)
  private
    FWidth, FHeight: Double;
  public
    constructor Create(AWidth, AHeight: Double);
    function Area: Double;
  end;

  TTriangle = class(TInterfacedObject, IShape)
  private
    FBase, FHeight: Double;
  public
    constructor Create(ABase, AHeight: Double);
    function Area: Double;
  end;

  TCircle = class(TInterfacedObject, IShape)
  private
    FRadius: Double;
  public
    constructor Create(ARadius: Double);
    function Area: Double;
  end;

{ TRectangle }

constructor TRectangle.Create(AWidth, AHeight: Double);
begin
  FWidth := AWidth;
  FHeight := AHeight;
end;

function TRectangle.Area: Double;
begin
  Result := FWidth * FHeight;
end;

{ TTriangle }

constructor TTriangle.Create(ABase, AHeight: Double);
begin
  FBase := ABase;
  FHeight := AHeight;
end;

function TTriangle.Area: Double;
begin
  Result := 0.5 * FBase * FHeight;
end;

{ TCircle }

constructor TCircle.Create(ARadius: Double);
begin
  FRadius := ARadius;
end;

function TCircle.Area: Double;
begin
  Result := PI * FRadius * FRadius;
end;

var
  Shapes: TList<IShape>;
  TotalArea: Double;
begin
  Shapes := TList<IShape>.Create;
  try
    Shapes.Add(TRectangle.Create(3, 4));
    Shapes.Add(TTriangle.Create(3, 4));
    Shapes.Add(TCircle.Create(2));

    TotalArea := 0;
    for var Shape in Shapes do
      TotalArea := TotalArea + Shape.Area;

    WriteLn('Total area: ', TotalArea:0:2);
  finally
    Shapes.Free;
  end;
end.
