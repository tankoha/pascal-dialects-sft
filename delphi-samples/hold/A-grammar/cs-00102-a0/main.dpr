program Centroid;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TPoint = record
    X, Y: Double;
  end;

var
  Points: TList<TPoint>;
  P: TPoint;
  SumX, SumY, Count: Double;
  CentroidX, CentroidY: Double;
  S: string;
begin
  Points := TList<TPoint>.Create;
  try
    while not Eof do
    begin
      ReadLn(S);
      if S <> '' then
      begin
        P.X := StrToFloatDef(S, 0);
        ReadLn(S);
        P.Y := StrToFloatDef(S, 0);
        Points.Add(P);
      end;
    end;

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
