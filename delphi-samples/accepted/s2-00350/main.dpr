program RectangleArea;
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

var
  Rect: Rectangle;
begin
  Rect := Rectangle.Create(10, 10);
  try
    Writeln('Area: ', Format('%0.2f', [Rect.Area]));
  finally
    Rect.Free;
  end;
end.
