program PointDistance;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TPoint = record
    X, Y: Integer;
    function DistanceTo(const Other: TPoint): Double;
    procedure Print;
    procedure SetCoordinates(X, Y: Integer);
  end;

  EInvalidCoordinates = class(Exception);

function TPoint.DistanceTo(const Other: TPoint): Double;
begin
  Result := Sqrt(Sqr(X - Other.X) + Sqr(Y - Other.Y));
end;

procedure TPoint.Print;
begin
  WriteLn('Point(', X, ', ', Y, ')');
end;

procedure TPoint.SetCoordinates(X, Y: Integer);
begin
  if (X < 0) or (Y < 0) then
    raise EInvalidCoordinates.Create('Coordinates must be non-negative.');
  Self.X := X;
  Self.Y := Y;
end;

var
  P1, P2: TPoint;
begin
  try
    P1.SetCoordinates(1, 2);
    P2.SetCoordinates(4, 6);
    P1.Print;
    P2.Print;
    WriteLn('Distance: ', P1.DistanceTo(P2):0:2);

    // Test with invalid coordinates
    P1.SetCoordinates(-1, 2);
  except
    on E: EInvalidCoordinates do
      Writeln('Error: ', E.Message);
  end;
end.
