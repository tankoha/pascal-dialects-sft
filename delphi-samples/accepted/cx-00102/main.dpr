program GridWalk;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TGridPoint = record
    X, Y: Integer;
    function StepsTo(const Other: TGridPoint): Integer;
    constructor Create(AX, AY: Integer);
  end;

function TGridPoint.StepsTo(const Other: TGridPoint): Integer;
begin
  Result := Abs(X - Other.X) + Abs(Y - Other.Y);
end;

constructor TGridPoint.Create(AX, AY: Integer);
begin
  X := AX;
  Y := AY;
end;

var
  Points: TList<TGridPoint>;
  Total: Integer;
  i: Integer;
begin
  Points := TList<TGridPoint>.Create;
  try
    Points.Add(TGridPoint.Create(1, 2));
    Points.Add(TGridPoint.Create(4, 6));
    Points.Add(TGridPoint.Create(0, 0));
    Points.Add(TGridPoint.Create(0, 5));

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
