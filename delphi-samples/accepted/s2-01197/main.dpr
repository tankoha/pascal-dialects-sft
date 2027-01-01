program ShapesDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  Shapes = class
  public
    function Area: Double; virtual;
  end;

  Circle = class(Shapes)
  private
    FRadius: Double;
  public
    constructor Create(Radius: Double);
    function Area: Double; override;
  end;

  Rectangle = class(Shapes)
  private
    FWidth, FHeight: Double;
  public
    constructor Create(Width, Height: Double);
    function Area: Double; override;
  end;

{ Shapes }

function Shapes.Area: Double;
begin
  Result := 0;
end;

{ Circle }

constructor Circle.Create(Radius: Double);
begin
  FRadius := Radius;
end;

function Circle.Area: Double;
begin
  Result := Pi * FRadius * FRadius;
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
  Circle1: Circle;
  Rectangle1: Rectangle;
begin
  Circle1 := Circle.Create(5.0);
  try
    WriteLn('Circle area: ', Circle1.Area:0:2);
  finally
    Circle1.Free;
  end;

  Rectangle1 := Rectangle.Create(4.0, 6.0);
  try
    WriteLn('Rectangle area: ', Rectangle1.Area:0:2);
  finally
    Rectangle1.Free;
  end;
end.
