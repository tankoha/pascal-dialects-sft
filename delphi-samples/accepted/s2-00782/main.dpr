program ShapeAreas;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.Math;

type
  Shape = class
  public
    function Area: Double; virtual;
  end;

  Circle = class(Shape)
  private
    FRadius: Double;
  public
    constructor Create(Radius: Double);
    function Area: Double; override;
  end;

  Rectangle = class(Shape)
  private
    FWidth, FHeight: Double;
  public
    constructor Create(Width, Height: Double);
    function Area: Double; override;
  end;

{ Shape }

function Shape.Area: Double;
begin
  Result := 0;
end;

{ Circle }

constructor Circle.Create(Radius: Double);
begin
  inherited Create;
  FRadius := Radius;
end;

function Circle.Area: Double;
begin
  Result := FRadius * FRadius * 2 * PI;
end;

{ Rectangle }

constructor Rectangle.Create(Width, Height: Double);
begin
  inherited Create;
  FWidth := Width;
  FHeight := Height;
end;

function Rectangle.Area: Double;
begin
  Result := FWidth * FHeight;
end;

var
  shapes: TList<Shape>;
  currentShape: Shape;
begin
  shapes := TList<Shape>.Create;
  try
    shapes.Add(Circle.Create(5));
    shapes.Add(Rectangle.Create(4, 6));

    for var i := 0 to shapes.Count - 1 do
    begin
      currentShape := shapes[i];
      try
        Writeln('Area: ', currentShape.Area:0:2);
      finally
        currentShape.Free;
      end;
    end;
  finally
    shapes.Free;
  end;
end.
