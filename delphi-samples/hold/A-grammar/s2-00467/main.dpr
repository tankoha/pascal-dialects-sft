program PointDistances;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TConverter<T> = reference to function(const V: T): Double;

  TPoint<T> = record
    X, Y: T;
    function SquaredDistance(const Other: TPoint<T>; Converter: TConverter<T>): Double;
  end;

function TPoint<T>.SquaredDistance(const Other: TPoint<T>; Converter: TConverter<T>): Double;
var
  DX, DY: Double;
begin
  DX := Converter(X) - Converter(Other.X);
  DY := Converter(Y) - Converter(Other.Y);
  Result := DX * DX + DY * DY;
end;

var
  Points: array of TPoint<Integer>;
  I, J: Integer;
  S: string;
  Dist: Double;
begin
  SetLength(Points, 5);
  Points[0].X := 0; Points[0].Y := 0;
  Points[1].X := 1; Points[1].Y := 1;
  Points[2].X := 1; Points[2].Y := 0;
  Points[3].X := 0; Points[3].Y := 1;
  Points[4].X := 2; Points[4].Y := 2;

  for I := 0 to 4 do
  begin
    S := IntToStr(Points[I].X) + ' ' + IntToStr(Points[I].Y);
    if Pos(' ', S) = 0 then
      raise Exception.Create('Input line must contain two integers');
  end;

  for I := 1 to 4 do
  begin
    Dist := Sqrt(Points[0].SquaredDistance(Points[I], Double));
    WriteLn(Format('%.2f', [Dist]));
  end;
end.
