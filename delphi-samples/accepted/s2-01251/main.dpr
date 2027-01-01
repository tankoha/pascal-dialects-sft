program GenericShapes;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  IShape = interface
    function Area: Double;
  end;

  Circle = class(TInterfacedObject, IShape)
  private
    FRadius: Double;
    procedure SetRadius(const Value: Double);
  public
    constructor Create(Radius: Double);
    property Radius: Double read FRadius write SetRadius;
    function Area: Double;
  end;

  Rectangle = class(TInterfacedObject, IShape)
  private
    FWidth: Double;
    FHeight: Double;
    procedure SetWidth(const Value: Double);
    procedure SetHeight(const Value: Double);
  public
    constructor Create(Width, Height: Double);
    property Width: Double read FWidth write SetWidth;
    property Height: Double read FHeight write SetHeight;
    function Area: Double;
  end;

{ Circle }

constructor Circle.Create(Radius: Double);
begin
  FRadius := Radius;
end;

procedure Circle.SetRadius(const Value: Double);
begin
  FRadius := Value;
end;

function Circle.Area: Double;
begin
  Result := 3.141592653589793 * FRadius * FRadius;
end;

{ Rectangle }

constructor Rectangle.Create(Width, Height: Double);
begin
  FWidth := Width;
  FHeight := Height;
end;

procedure Rectangle.SetWidth(const Value: Double);
begin
  FWidth := Value;
end;

procedure Rectangle.SetHeight(const Value: Double);
begin
  FHeight := Value;
end;

function Rectangle.Area: Double;
begin
  Result := FWidth * FHeight;
end;

var
  Shapes: TList<IShape>;
  CircleShape: Circle;
  RectangleShape: Rectangle;
begin
  Shapes := TList<IShape>.Create;
  try
    CircleShape := Circle.Create(5);
    RectangleShape := Rectangle.Create(6, 4);
    Shapes.Add(CircleShape);
    Shapes.Add(RectangleShape);

    for var Shape in Shapes do
      Writeln('Area: ', Shape.Area:0:14);
  finally
    Shapes.Free;
  end;
end.
