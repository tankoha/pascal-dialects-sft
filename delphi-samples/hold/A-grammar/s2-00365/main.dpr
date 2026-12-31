program SortPoints;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Defaults;

type
  TPoint = record
    X, Y: Integer;
  end;

  SortException = class(Exception);

  procedure SortArray<T>(var Arr: array of T; Compare: IComparer<T>);
  function ComparePoints(const A, B: TPoint): Integer;

procedure SortArray<T>(var Arr: array of T; Compare: IComparer<T>);
var
  i, j: Integer;
  Temp: T;
begin
  for i := Low(Arr) to High(Arr) - 1 do
  begin
    for j := i + 1 to High(Arr) do
    begin
      if Compare.Compare(Arr[i], Arr[j]) > 0 then
      begin
        Temp := Arr[i];
        Arr[i] := Arr[j];
        Arr[j] := Temp;
      end;
    end;
  end;
end;

function ComparePoints(const A, B: TPoint): Integer;
begin
  Result := A.X - B.X;
end;

var
  Points: array of TPoint;
  i: Integer;
begin
  SetLength(Points, 3);
  Points[0].X := 3; Points[0].Y := 3;
  Points[1].X := 1; Points[1].Y := 1;
  Points[2].X := 2; Points[2].Y := 2;

  if Length(Points) = 0 then
    raise SortException.Create('Array is empty')
  else
  begin
    SortArray<TPoint>(Points, TComparer<TPoint>.Construct(ComparePoints));
    for i := Low(Points) to High(Points) do
      WriteLn(Format('(%d, %d)', [Points[i].X, Points[i].Y]));
  end;
end.
