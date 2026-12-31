program ShapeDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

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
  Result := Pi * Sqr(FRadius);
end;

var
  R: Rectangle;
  C: Circle;
begin
  R := Rectangle.Create(4, 6);
  try
    WriteLn('Rectangle area: ', R.Area:0:2);
  finally
    R.Free;
  end;

  C := Circle.Create(5);
  try
    WriteLn('Circle area: ', C.Area:0:2);
  finally
    C.Free;
  end;
end.
