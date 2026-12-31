program RectangleArea;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TCalcAreaProc = reference to procedure;

  Rectangle = class
  private
    FWidth, FHeight: Integer;
  public
    constructor Create(Width, Height: Integer);
    property Width: Integer read FWidth write FWidth;
    property Height: Integer read FHeight write FHeight;
    function Area(const CalcArea: TCalcAreaProc): Integer;
  end;

constructor Rectangle.Create(Width, Height: Integer);
begin
  FWidth := Width;
  FHeight := Height;
end;

function Rectangle.Area(const CalcArea: TCalcAreaProc): Integer;
begin
  CalcArea;
  Result := FWidth * FHeight;
end;

var
  Rect1, Rect2: Rectangle;
begin
  Rect1 := Rectangle.Create(4, 5);
  try
    Rect2 := Rectangle.Create(10, 20);
    try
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
    finally
      Rect2.Free;
    end;
  finally
    Rect1.Free;
  end;
end.
