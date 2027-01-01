program RectangleArea;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  Shape = class
  public
    function Area: Integer; virtual;
  end;

  Rectangle = class(Shape)
  private
    FWidth, FHeight: Integer;
  public
    constructor Create(const Width, Height: string);
    function Area: Integer; override;
  end;

{ Shape }

function Shape.Area: Integer;
begin
  Result := 0;
end;

{ Rectangle }

constructor Rectangle.Create(const Width, Height: string);
var
  WidthInt, HeightInt: Integer;
begin
  if not TryStrToInt(Width, WidthInt) or not TryStrToInt(Height, HeightInt) then
    raise Exception.Create('Invalid input');
  FWidth := WidthInt;
  FHeight := HeightInt;
end;

function Rectangle.Area: Integer;
begin
  Result := FWidth * FHeight;
end;

var
  Rect: Rectangle;
  WidthStr, HeightStr: string;
begin
  WidthStr := '10';
  HeightStr := '5';
  Rect := nil;
  try
    Rect := Rectangle.Create(WidthStr, HeightStr);
    try
      Writeln('Area: ', Rect.Area);
    except
      on E: Exception do
        Writeln('Invalid input');
    end;
  finally
    Rect.Free;
  end;
end.
