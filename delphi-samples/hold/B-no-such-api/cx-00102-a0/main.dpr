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
  Total: Integer;
  i: Integer;
begin
  Points := TList<TGridPoint>.Create;
  try
    Points.Add(TGridPoint.Create(X: 1; Y: 2));
    Points.Add(TGridPoint.Create(X: 4; Y: 6));
    Points.Add(TGridPoint.Create(X: 0; Y: 0));
    Points.Add(TGridPoint.Create(X: 0; Y: 5));

    Total := 0;
    for i := 0 to Points.Count - 2 do
    begin
      Writeln('(', Points[i].X, ',', Points[i].Y, ') -> (', Points[i + 1].X, ',', Points[i + 1].Y, '): ', Points[i].StepsTo(Points[i + 1]));
      Total := Total + Points[i].StepsTo(Points[i + 1]);
    end;
    Writeln('Total: ', Total);
  finally
    Points.Free;
  end;
end.
