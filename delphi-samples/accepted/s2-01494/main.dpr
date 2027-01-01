program PointDistances;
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
  X, Y: Integer;
  Distance: Double;
begin
  Points := TList<TPoint>.Create;
  try
    while not Eof do
    begin
      ReadLn(X, Y);
      P.X := X;
      P.Y := Y;
      Points.Add(P);
    end;

    for var I := 0 to Points.Count - 2 do
    begin
      Distance := Sqrt(Sqr(Points[I+1].X - Points[I].X) + Sqr(Points[I+1].Y - Points[I].Y));
      WriteLn(Format('%.2f', [Distance]));
    end;
  finally
    Points.Free;
  end;
end.
