program GenericPoint;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TPoint<T> = record
    X, Y: T;
  end;

var
  Points: array of TPoint<Integer>;
  P: TPoint<Integer>;
  i: Integer;
begin
  SetLength(Points, 3);
  P.X := 1; P.Y := 2; Points[0] := P;
  P.X := 3; P.Y := 4; Points[1] := P;
  P.X := 5; P.Y := 6; Points[2] := P;

  for i := 0 to High(Points) do
    WriteLn('Point(', Points[i].X, ', ', Points[i].Y, ')');
end.
