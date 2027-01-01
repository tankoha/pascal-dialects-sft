program ShapeDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Shape = class
  public
    function Area: Double; virtual;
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

{ Shape }

function Shape.Area: Double;
begin
  Result := 0;
end;

{ Rectangle }

constructor Rectangle.Create(AWidth, AHeight: Double);
begin
  inherited Create;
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
  inherited Create;
  FRadius := ARadius;
end;

function Circle.Area: Double;
begin
  Result := FRadius * FRadius * 3.14159;
end;

var
  Rect: Rectangle;
  CircleInst: Circle;
begin
  Rect := Rectangle.Create(4, 6);
  Writeln('Rectangle area: ', Rect.Area:0:2);
  Rect.Free;

  CircleInst := Circle.Create(5);
  Writeln('Circle area: ', CircleInst.Area:0:2);
  CircleInst.Free;
end.
