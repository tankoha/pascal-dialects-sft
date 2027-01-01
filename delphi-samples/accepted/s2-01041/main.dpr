program ShapeAreas;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  Shape = class
  public
    function Area: Double; virtual;
    function ToString: string; virtual;
  end;

  Circle = class(Shape)
  private
    FRadius: Double;
  public
    constructor Create(Radius: Double);
    function Area: Double; override;
    function ToString: string; override;
  end;

  Rectangle = class(Shape)
  private
    FWidth, FHeight: Double;
  public
    constructor Create(Width, Height: Double);
    function Area: Double; override;
    function ToString: string; override;
  end;

{ Shape }

function Shape.Area: Double;
begin
  Result := 0;
end;

function Shape.ToString: string;
begin
  Result := 'Shape';
end;

{ Circle }

constructor Circle.Create(Radius: Double);
begin
  FRadius := Radius;
end;

function Circle.Area: Double;
begin
  Result := 3.1415926535 * FRadius * FRadius;
end;

function Circle.ToString: string;
begin
  Result := 'Circle';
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

function Rectangle.ToString: string;
begin
  Result := 'Rectangle';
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
        if currentShape is Circle then
          Writeln(currentShape.ToString + ': Area = ' + Format('%.8f', [currentShape.Area]))
        else
          Writeln(currentShape.ToString + ': Area = ' + IntToStr(Round(currentShape.Area)));
      finally
        currentShape.Free;
      end;
    end;
  finally
    shapes.Free;
  end;
end.
