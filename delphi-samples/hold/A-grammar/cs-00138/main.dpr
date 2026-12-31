program SortPointsDelphi;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Generics.Defaults;

type
  TPoint = record
    X, Y: Integer;
  end;

  TPointComparer = class(TComparer<TPoint>)
  public
    function Compare(const A, B: TPoint): Integer; override;
  end;

var
  Points: TList<TPoint>;
  P: TPoint;
  comparer: TPointComparer;
begin
  comparer := TPointComparer.Create;
  try
    Points := TList<TPoint>.Create;
    try
      P.X := 3; P.Y := 1; Points.Add(P);
      P.X := 1; P.Y := 2; Points.Add(P);
      P.X := 2; P.Y := 3; Points.Add(P);

      Points.Sort(comparer);

      for P in Points do
        WriteLn(P.X, ', ', P.Y);
    finally
      Points.Free;
    end;
  finally
    comparer.Free;
  end;
end.

{ TPointComparer }

function TPointComparer.Compare(const A, B: TPoint): Integer;
begin
  Result := A.X - B.X;
end.
