program GeometryShapes;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.Math;

type
  IShape = interface
    function Area: Double;
    function Perimeter: Double;
  end;

  Circle = class(TInterfacedObject, IShape)
  private
    FRadius: Double;
  public
    constructor Create(Radius: Double);
    function Area: Double;
    function Perimeter: Double;
  end;

  Rectangle = class(TInterfacedObject, IShape)
  private
    FWidth, FHeight: Double;
  public
    constructor Create(Width, Height: Double);
    function Area: Double;
    function Perimeter: Double;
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

function Circle.Perimeter: Double;
begin
  Result := 2 * Pi * FRadius;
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

function Rectangle.Perimeter: Double;
begin
  Result := 2 * (FWidth + FHeight);
end;

var
  shapes: TList<IShape>;
  shape: IShape;
begin
  shapes := TList<IShape>.Create;
  try
    shapes.Add(Circle.Create(5.0));
    shapes.Add(Rectangle.Create(4.0, 6.0));

    for var i := 0 to shapes.Count - 1 do
    begin
      shape := shapes[i];
      try
        if shape is Circle then
          Writeln(Format('Circle: Area=%.2f, Perimeter=%.2f',
            [shape.Area, shape.Perimeter]))
        else
          Writeln(Format('Rectangle: Area=%.2f, Perimeter=%.2f',
            [shape.Area, shape.Perimeter]));
      finally
        shape := nil;
      end;
    end;
  finally
    shapes.Free;
  end;
end.
