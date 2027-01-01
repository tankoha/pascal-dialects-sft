program ShapeAreas;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  Shape = class
  public
    function Area: Double; virtual; abstract;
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

{ Circle }

constructor Circle.Create(Radius: Double);
begin
  FRadius := Radius;
end;

function Circle.Area: Double;
begin
  Result := 3.1415926535 * FRadius * FRadius;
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
begin
  shapes := TList<Shape>.Create;
  try
    shapes.Add(Circle.Create(5));
    shapes.Add(Rectangle.Create(4, 6));

    for var item in shapes do
    begin
      try
        WriteLn('Area: ', item.Area:0:2);
      finally
        item.Free;
      end;
    end;
  finally
    shapes.Free;
  end;
end.
