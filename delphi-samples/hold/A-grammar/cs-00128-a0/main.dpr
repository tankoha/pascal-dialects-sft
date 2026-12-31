program RectangleArea;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Rectangle = class
  private
    FWidth, FHeight: Integer;
  public
    constructor Create(Width, Height: Integer);
    property Width: Integer read FWidth write FWidth;
    property Height: Integer read FHeight write FHeight;
    class function Area(const CalcArea: TProc): Integer;
  end;

constructor Rectangle.Create(Width, Height: Integer);
begin
  FWidth := Width;
  FHeight := Height;
end;

class function Rectangle.Area(const CalcArea: TProc): Integer;
var
  Calc: Integer;
begin
  CalcArea;
  Calc := FWidth * FHeight;
  Result := Calc;
end;

var
  Rect1, Rect2: Rectangle;
begin
  Rect1 := Rectangle.Create(4, 5);
  Rect2 := Rectangle.Create(10, 20);

  Writeln(Rect1.Area(
    procedure
    begin
      Writeln('Calculating area for rectangle 1...');
    end
  ));

  Writeln(Rect2.Area(
    procedure
    begin
      Writeln('Calculating area for rectangle 2...');
    end
  ));
end.
