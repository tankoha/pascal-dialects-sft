program EuclideanDistance;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  Point = class
  private
    FX, FY: Integer;
  public
    property X: Integer read FX write FX;
    property Y: Integer read FY write FY;
    function Distance(const Other: Point): Double;
  end;

{ Point }

function Point.Distance(const Other: Point): Double;
begin
  Result := Sqrt(Sqr(X - Other.X) + Sqr(Y - Other.Y));
end;

var
  P1, P2: Point;
begin
  P1 := Point.Create;
  P2 := Point.Create;
  try
    P1.X := 3; P1.Y := 4;
    P2.X := 6; P2.Y := 8;
    Writeln(Format('%.2f', [P1.Distance(P2)]));
  finally
    P1.Free;
    P2.Free;
  end;
end.
