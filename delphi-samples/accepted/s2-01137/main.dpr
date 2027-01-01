program DistanceCalculator;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math, System.Generics.Collections;

type
  TPoint = record
    X, Y: Integer;
  end;

var
  Points: TList<TPoint>;
  P: TPoint;
  Distance: Double;
begin
  Points := TList<TPoint>.Create;
  try
    while not SeekEof do
    begin
      Read(P.X, P.Y);
      Points.Add(P);
    end;

    for var i := 0 to Points.Count - 2 do
    begin
      Distance := Sqrt(Sqr(Points[i+1].X - Points[i].X) + Sqr(Points[i+1].Y - Points[i].Y));
      WriteLn(Format('%.2f', [Distance]));
    end;
  finally
    Points.Free;
  end;
end.
