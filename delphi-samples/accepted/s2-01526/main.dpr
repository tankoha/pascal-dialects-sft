program RectangleProgram;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Rectangle = record
  private
    FWidth, FHeight: Integer;
  public
    constructor Create(AWidth, AHeight: Integer);
    function Area: Integer;
    function Perimeter: Integer;
    function ToString: string;
  end;

{ Rectangle }

constructor Rectangle.Create(AWidth, AHeight: Integer);
begin
  FWidth := AWidth;
  FHeight := AHeight;
end;

function Rectangle.Area: Integer;
begin
  Result := FWidth * FHeight;
end;

function Rectangle.Perimeter: Integer;
begin
  Result := 2 * (FWidth + FHeight);
end;

function Rectangle.ToString: string;
begin
  Result := Format('Rectangle(Width=%d, Height=%d)', [FWidth, FHeight]);
end;

var
  Rect: Rectangle;
begin
  Rect := Rectangle.Create(10, 5);
  try
    Writeln(Rect.ToString);
    Writeln('Area: ', Rect.Area);
    Writeln('Perimeter: ', Rect.Perimeter);
  finally
    // No Free needed for records
  end;
end.
