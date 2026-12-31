program Centroid;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math, System.Generics.Collections;

type
  TPoint = record
    X, Y: Double;
  end;

var
  Points: TList<TPoint>;
  P: TPoint;
  SumX, SumY, Count: Double;
  CentroidX, CentroidY: Double;
begin
  Points := TList<TPoint>.Create;
  try
    P.X := 1; P.Y := 2; Points.Add(P);
    P.X := 3; P.Y := 4; Points.Add(P);
    P.X := 5; P.Y := 6; Points.Add(P);

    SumX := 0; SumY := 0; Count := 0;
    for var I := 0 to Points.Count - 1 do
    begin
      SumX := SumX + Points[I].X;
      SumY := SumY + Points[I].Y;
      Count := Count + 1;
    end;

    CentroidX := SumX / Count;
    CentroidY := SumY / Count;

    WriteLn(Format('%.1f', [CentroidX]), ' ', Format('%.1f', [CentroidY]));
  finally
    Points.Free;
  end;
end.
