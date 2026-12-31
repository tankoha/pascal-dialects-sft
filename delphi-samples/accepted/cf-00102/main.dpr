program GridWalk;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TGridPoint = record
    X, Y: Integer;
    function StepsTo(const Other: TGridPoint): Integer;
  end;

function TGridPoint.StepsTo(const Other: TGridPoint): Integer;
begin
  Result := Abs(X - Other.X) + Abs(Y - Other.Y);
end;

var
  Points: TList<TGridPoint>;
  P, Next: TGridPoint;
  Total: Integer;
begin
  Points := TList<TGridPoint>.Create;
  try
    P.X := 1; P.Y := 2; Points.Add(P);
    P.X := 4; P.Y := 6; Points.Add(P);
    P.X := 0; P.Y := 0; Points.Add(P);
    P.X := 0; P.Y := 5; Points.Add(P);

    Total := 0;
    for var I := 0 to Points.Count - 2 do
    begin
      P := Points[I];
      Next := Points[I + 1];
      Writeln('(', P.X, ',', P.Y, ') -> (', Next.X, ',', Next.Y, '): ', P.StepsTo(Next));
      Total := Total + P.StepsTo(Next);
    end;
    Writeln('Total: ', Total);
  finally
    Points.Free;
  end;
end.
