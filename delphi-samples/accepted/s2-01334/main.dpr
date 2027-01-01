program FloatingPointAreaCalculation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math, System.Generics.Collections;

type
  Shape = class
  public
    function Area: Double; virtual; abstract;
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

constructor Rectangle.Create(AWidth, AHeight: Double);
begin
  FWidth := AWidth;
  FHeight := AHeight;
end;

function Rectangle.Area: Double;
begin
  Result := FWidth * FHeight;
end;

constructor Circle.Create(ARadius: Double);
begin
  FRadius := ARadius;
end;

function Circle.Area: Double;
begin
  Result := Pi * FRadius * FRadius;
end;

var
  shapes: TList<Shape>;
  s: Shape;
begin
  shapes := TList<Shape>.Create;
  try
    shapes.Add(Rectangle.Create(4, 5));
    shapes.Add(Circle.Create(5));
    for s in shapes do
    begin
      try
        WriteLn('Area: ', s.Area:0:2);
      finally
        s.Free;
      end;
    end;
  finally
    shapes.Free;
  end;
end.
