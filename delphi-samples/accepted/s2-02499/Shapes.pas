unit Shapes;

interface

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.Math;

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

implementation

{ TCircle }

constructor TCircle.Create(Radius: Double);
begin
  FRadius := Radius;
end;

function TCircle.Area: Double;
begin
  Result := FRadius * FRadius * PI;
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

end.
