program ShapeAreas;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.Math;

type
  TShape = class
  public
    function Area: Double; virtual; abstract;
    function GetTypeName: string; virtual;
  end;

  TCircle = class(TShape)
  private
    FRadius: Double;
  public
    constructor Create(Radius: Double);
    function Area: Double; override;
    function GetTypeName: string; override;
  end;

  TRectangle = class(TShape)
  private
    FWidth, FHeight: Double;
  public
    constructor Create(Width, Height: Double);
    function Area: Double; override;
    function GetTypeName: string; override;
  end;

{ TShape }

function TShape.GetTypeName: string;
begin
  Result := 'Shape';
end;

{ TCircle }

constructor TCircle.Create(Radius: Double);
begin
  inherited Create;
  FRadius := Radius;
end;

function TCircle.Area: Double;
begin
  Result := PI * FRadius * FRadius;
end;

function TCircle.GetTypeName: string;
begin
  Result := 'Circle';
end;

{ TRectangle }

constructor TRectangle.Create(Width, Height: Double);
begin
  inherited Create;
  FWidth := Width;
  FHeight := Height;
end;

function TRectangle.Area: Double;
begin
  Result := FWidth * FHeight;
end;

function TRectangle.GetTypeName: string;
begin
  Result := 'Rectangle';
end;

var
  Shapes: TList<TShape>;
  Shape: TShape;
begin
  Shapes := TList<TShape>.Create;
  try
    Shapes.Add(TCircle.Create(5.0));
    Shapes.Add(TRectangle.Create(4.0, 6.0));

    for var i := 0 to Shapes.Count - 1 do
    begin
      Shape := Shapes[i];
      try
        Writeln(Shape.GetTypeName, ' area: ', Shape.Area:0:2);
      finally
        Shape.Free;
      end;
    end;
  finally
    Shapes.Free;
  end;
end.
