program Shapes;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.Math;

type
  Shape = class
  public
    function CalculateArea: Double; virtual; abstract;
    class function CircleArea(Radius: Double): Double;
  end;

  Circle = class(Shape)
  private
    FRadius: Double;
  public
    constructor Create(Radius: Double);
    function CalculateArea: Double; override;
  end;

  Rectangle = class(Shape)
  private
    FWidth, FHeight: Double;
  public
    constructor Create(Width, Height: Double);
    function CalculateArea: Double; override;
  end;

{ Shape }

class function Shape.CircleArea(Radius: Double): Double;
begin
  Result := PI * Radius * Radius;
end;

{ Circle }

constructor Circle.Create(Radius: Double);
begin
  FRadius := Radius;
end;

function Circle.CalculateArea: Double;
begin
  Result := Shape.CircleArea(FRadius);
end;

{ Rectangle }

constructor Rectangle.Create(Width, Height: Double);
begin
  FWidth := Width;
  FHeight := Height;
end;

function Rectangle.CalculateArea: Double;
begin
  Result := FWidth * FHeight;
end;

var
  Shapes: TList<Shape>;
  CurrentShape: Shape;
begin
  Shapes := TList<Shape>.Create;
  try
    Shapes.Add(Rectangle.Create(4.0, 5.0));
    Shapes.Add(Rectangle.Create(3.0, 3.0));
    Shapes.Add(Circle.Create(2.5));

    for var I := 0 to Shapes.Count - 1 do
    begin
      CurrentShape := Shapes[I];
      try
        Writeln(CurrentShape.CalculateArea:0:2);
      finally
        CurrentShape.Free;
      end;
    end;
  finally
    Shapes.Free;
  end;
end.
