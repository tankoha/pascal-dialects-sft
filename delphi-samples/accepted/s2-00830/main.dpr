program TriangleArea;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Shape = class
  public
    function CalculateArea: Double; virtual;
  end;

  Triangle = class(Shape)
  private
    FBase, FHeight: Double;
  public
    constructor Create(Base, Height: Double);
    function CalculateArea: Double; override;
  end;

{ Shape }

function Shape.CalculateArea: Double;
begin
  Result := 0;
end;

{ Triangle }

constructor Triangle.Create(Base, Height: Double);
begin
  inherited Create;
  FBase := Base;
  FHeight := Height;
end;

function Triangle.CalculateArea: Double;
begin
  Result := (FBase * FHeight) / 2;
end;

var
  Tri: Triangle;
begin
  Tri := Triangle.Create(3, 4);
  try
    Writeln('Area: ', Tri.CalculateArea:0:2);
  finally
    Tri.Free;
  end;
end.
