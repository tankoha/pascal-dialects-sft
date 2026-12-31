program Geometry;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.Math;

type
  Point = class
  private
    FX, FY: Integer;
  public
    constructor Create(X, Y: Integer);
    function Distance: Double; virtual;
    property X: Integer read FX write FX;
    property Y: Integer read FY write FY;
  end;

  ColorPoint = class(Point)
  private
    FColor: string;
  public
    constructor Create(X, Y: Integer; Color: string);
    function Distance: Double; override;
    property Color: string read FColor write FColor;
  end;

  SizePoint = class(Point)
  private
    FSize: Integer;
  public
    constructor Create(X, Y: Integer; Size: Integer);
    function Distance: Double; override;
    property Size: Integer read FSize write FSize;
  end;

{ Point }

constructor Point.Create(X, Y: Integer);
begin
  FX := X;
  FY := Y;
end;

function Point.Distance: Double;
begin
  Result := Sqrt((X * X) + (Y * Y));
end;

{ ColorPoint }

constructor ColorPoint.Create(X, Y: Integer; Color: string);
begin
  inherited Create(X, Y);
  FColor := Color;
end;

function ColorPoint.Distance: Double;
begin
  Result := inherited Distance + Length(Color);
end;

{ SizePoint }

constructor SizePoint.Create(X, Y: Integer; Size: Integer);
begin
  inherited Create(X, Y);
  FSize := Size;
end;

function SizePoint.Distance: Double;
begin
  Result := inherited Distance + Size;
end;

var
  points: TList<Point>;
  p: Point;
begin
  points := TList<Point>.Create;
  try
    points.Add(Point.Create(3, 4));
    points.Add(ColorPoint.Create(1, 2, 'Red'));
    points.Add(SizePoint.Create(0, 0, 5));

    for var i := 0 to points.Count - 1 do
    begin
      p := points[i];
      try
        Writeln(Format('Distance: %.2f', [p.Distance]));
      finally
        p.Free;
      end;
    end;
  finally
    points.Free;
  end;
end.
