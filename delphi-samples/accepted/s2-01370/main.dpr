program ShapeAreas;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.Math;

type
  Shape = class
  public
    function Area: Double; virtual;
  end;

  Rectangle = class(Shape)
  private
    FWidth, FHeight: Double;
  public
    constructor Create(AWidth, AHeight: Double);
    function Area: Double; override;
  end;

  Circle = class(Shape)
  private
    FRadius: Double;
  public
    constructor Create(ARadius: Double);
    function Area: Double; override;
  end;

{ Shape }

function Shape.Area: Double;
begin
  Result := 0;
end;

{ Rectangle }

constructor Rectangle.Create(AWidth, AHeight: Double);
begin
  FWidth := AWidth;
  FHeight := AHeight;
end;

function Rectangle.Area: Double;
begin
  Result := FWidth * FHeight;
end;

{ Circle }

constructor Circle.Create(ARadius: Double);
begin
  FRadius := ARadius;
end;

function Circle.Area: Double;
begin
  Result := PI * FRadius * FRadius;
end;

var
  shapes: TList<Shape>;
  currentShape: Shape;
begin
  shapes := TList<Shape>.Create;
  try
    shapes.Add(Rectangle.Create(3, 4));
    shapes.Add(Circle.Create(5));

    for var i := 0 to shapes.Count - 1 do
    begin
      currentShape := shapes[i];
      try
        WriteLn('Area: ', currentShape.Area:0:2);
      finally
        currentShape.Free;
      end;
    end;
  finally
    shapes.Free;
  end;
end.
