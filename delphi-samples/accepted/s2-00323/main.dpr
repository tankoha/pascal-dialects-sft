program ManhattanDistanceExample;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TPoint = record
    X, Y: Integer;
  end;

  TUtils = class
  public
    class function ManhattanDistance<T>(const A, B: T): Integer;
  end;

class function TUtils.ManhattanDistance<T>(const A, B: T): Integer;
begin
  Result := Abs(TPoint(A).X - TPoint(B).X) + Abs(TPoint(A).Y - TPoint(B).Y);
end;

var
  P1, P2: TPoint;
begin
  P1.X := 1;
  P1.Y := 2;
  P2.X := 4;
  P2.Y := 6;
  Writeln('Manhattan distance: ', TUtils.ManhattanDistance<TPoint>(P1, P2));
end.
