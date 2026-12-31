program RectangleArea;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Shape = class
  public
    function Area: string; virtual;
  end;

  Rectangle = class(Shape)
  private
    FWidth, FHeight: Integer;
  public
    constructor Create(AWidth, AHeight: Integer);
    function Area: string; override;
  end;

{ Shape }

function Shape.Area: string;
begin
  Result := '';
end;

{ Rectangle }

constructor Rectangle.Create(AWidth, AHeight: Integer);
begin
  inherited Create;
  FWidth := AWidth;
  FHeight := AHeight;
end;

function Rectangle.Area: string;
begin
  Result := 'Area: ' + IntToStr(FWidth * FHeight);
end;

var
  rect: Rectangle;
begin
  rect := Rectangle.Create(5, 3);
  try
    Writeln(rect.Area);
  finally
    rect.Free;
  end;
end.
