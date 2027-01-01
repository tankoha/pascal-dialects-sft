program SortPoints;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.Generics.Defaults;

type
  TPoint = record
    X, Y: Integer;
    procedure Print;
  end;

procedure TPoint.Print;
begin
  WriteLn('(', X, ', ', Y, ')');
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
    P.X := 2; P.Y := 5; Points.Add(P);
    P.X := 4; P.Y := 1; Points.Add(P);

    Points.Sort(TComparer<TPoint>.Construct(
      function(const A, B: TPoint): Integer
      begin
        if A.X > B.X then
          Result := -1
        else if A.X < B.X then
          Result := 1
        else
          Result := 0;
      end));

    for var I := 0 to Points.Count - 1 do
      Points[I].Print;
  finally
    Points.Free;
  end;
end.
