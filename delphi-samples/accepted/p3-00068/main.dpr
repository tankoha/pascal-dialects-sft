program ManhattanDistance;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Point = class
  public
    X, Y: Integer;
  end;

var
  P1, P2: Point;
  Distance: Integer;
  CalcDistance: reference to function(P1, P2: Point): Integer;
begin
  P1 := Point.Create;
  P1.X := 3;
  P1.Y := 4;

  P2 := Point.Create;
  P2.X := 6;
  P2.Y := 2;

  CalcDistance := function(P1, P2: Point): Integer
  begin
    Result := Abs(P1.X - P2.X) + Abs(P1.Y - P2.Y);
  end;

  Distance := CalcDistance(P1, P2);
  Writeln(Distance);

  P1.Free;
  P2.Free;
end.
