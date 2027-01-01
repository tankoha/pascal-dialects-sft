program InheritanceExample;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Math;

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

constructor Circle.Create(Radius: Double);
begin
  FRadius := Radius;
end;

function Circle.Area: Double;
begin
  Result := 2 * PI * FRadius * FRadius;
end;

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
  Shapes: TList<Shape>;
  S: Shape;
begin
  Shapes := TList<Shape>.Create;
  try
    Shapes.Add(Circle.Create(5.0));
    Shapes.Add(Rectangle.Create(4.0, 6.0));

    for var I := 0 to Shapes.Count - 1 do
    begin
      S := Shapes[I];
      try
        WriteLn('Area: ', S.Area:0:2);
      finally
        S.Free;
      end;
    end;
  finally
    Shapes.Free;
  end;
end.
