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
  Result := 0.0;
end;

{ Circle }

constructor Circle.Create(Radius: Double);
begin
  FRadius := Radius;
end;

function Circle.Area: Double;
begin
  Result := PI * FRadius * FRadius;
end;

{ Rectangle }

constructor Rectangle.Create(Width, Height: Double);
begin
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
    shapes.Add(Circle.Create(5.0));
    shapes.Add(Rectangle.Create(3.0, 4.0));

    for var i := 0 to shapes.Count - 1 do
    begin
      currentShape := shapes[i];
      try
        Writeln(Format('%.2f', [currentShape.Area]));
      finally
        currentShape.Free;
      end;
    end;
  finally
    shapes.Free;
  end;
end.
