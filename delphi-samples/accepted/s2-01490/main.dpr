program TotalArea;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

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

{ Rectangle }

constructor Rectangle.Create(AWidth, AHeight: Double);
begin
  FWidth := AWidth;
  FHeight := AHeight;
end;

function Rectangle.Area: Double;
begin
  Result := FWidth * FHeight;
end;

{ Circle }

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
  totalArea: Double;
  item: Shape;
begin
  shapes := TList<Shape>.Create;
  try
    shapes.Add(Rectangle.Create(4, 5));
    shapes.Add(Circle.Create(3));

    totalArea := 0;
    for var i := 0 to shapes.Count - 1 do
    begin
      item := shapes[i];
      try
        totalArea := totalArea + item.Area;
      finally
        item.Free;
      end;
    end;

    Writeln(Format('Total area: %.2f', [totalArea]));
  finally
    shapes.Free;
  end;
end.
