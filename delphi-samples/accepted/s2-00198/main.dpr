program FindMaxRecord;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Generics.Defaults;

type
  TPoint = record
    X, Y: Integer;
  end;

function FindMaxPoint(Points: TList<TPoint>; cmp: IComparer<TPoint>): TPoint;
var
  I: Integer;
begin
  if Points.Count = 0 then
    raise Exception.Create('List is empty');
  Result := Points[0];
  for I := 1 to Points.Count - 1 do
    if cmp.Compare(Points[I], Result) > 0 then
      Result := Points[I];
end;

var
  Points: TList<TPoint>;
  P: TPoint;
  Comparer: IComparer<TPoint>;
begin
  Points := TList<TPoint>.Create;
  try
    P.X := 1; P.Y := 2; Points.Add(P);
    P.X := 3; P.Y := 4; Points.Add(P);
    P.X := 5; P.Y := 6; Points.Add(P);

    Comparer := TComparer<TPoint>.Construct(
      function(const A, B: TPoint): Integer
      begin
        Result := A.X * A.X + A.Y * A.Y - (B.X * B.X + B.Y * B.Y);
      end);
    P := FindMaxPoint(Points, Comparer);
    WriteLn('Max point: (', P.X, ', ', P.Y, ')');
  finally
    Points.Free;
  end;
end.
