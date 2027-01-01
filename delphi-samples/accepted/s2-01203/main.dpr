program ShapeAreas;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  IShape = interface
  ['{00000000-0000-0000-0000-000000000000}']
    function Area: Double;
  end;

  TRectangle = record
    Width, Height: Double;
    function GetArea: Double;
  end;

  TCircle = record
    Radius: Double;
    function GetArea: Double;
  end;

{ TRectangle }

function TRectangle.GetArea: Double;
begin
  Result := Width * Height;
end;

{ TCircle }

function TCircle.GetArea: Double;
begin
  Result := PI * Radius * Radius;
end;

var
  Rect: TRectangle;
  Circ: TCircle;
begin
  Rect.Width := 3;
  Rect.Height := 4;
  Writeln('Rectangle area: ', Rect.GetArea:0:2);

  Circ.Radius := 5;
  Writeln('Circle area: ', Circ.GetArea:0:2);
end.
