program PointList;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TPoint = record
    X, Y: Integer;
    function ToString: string;
  end;

function TPoint.ToString: string;
begin
  Result := Format('(%d, %d)', [X, Y]);
end;

var
  Points: TList<TPoint>;
  P: TPoint;
begin
  Points := TList<TPoint>.Create;
  try
    P.X := 1; P.Y := 2; Points.Add(P);
    P.X := 3; P.Y := 4; Points.Add(P);
    P.X := 5; P.Y := 6; Points.Add(P);

    for var I := 0 to Points.Count - 1 do
    begin
      try
        P := Points[I];
        WriteLn(P.ToString);
      except
        on E: EListError do
          WriteLn('Error accessing list: ', E.Message);
      end;
    end;
  finally
    Points.Free;
  end;
end.
