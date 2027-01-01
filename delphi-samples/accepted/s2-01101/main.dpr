program RectangleArea;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Shape = class
  public
    function GetArea: Integer; virtual;
  end;

  Rectangle = class(Shape)
  private
    FWidth, FHeight: Integer;
  public
    constructor Create(Width, Height: Integer);
    function GetArea: Integer; override;
  end;

{ Shape }

function Shape.GetArea: Integer;
begin
  Result := 0;
end;

{ Rectangle }

constructor Rectangle.Create(Width, Height: Integer);
begin
  inherited Create;
  FWidth := Width;
  FHeight := Height;
end;

function Rectangle.GetArea: Integer;
begin
  Result := FWidth * FHeight;
end;

var
  Rect: Rectangle;
begin
  Rect := Rectangle.Create(5, 10);
  try
    Writeln('Area: ', Rect.GetArea);
  finally
    Rect.Free;
  end;
end.
