program GenericPoint;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TPoint<T> = record
    X, Y: T;
  end;

var
  Points: TList<TPoint<Integer>>;
  P: TPoint<Integer>;
begin
  Points := TList<TPoint<Integer>>.Create;
  try
    P.X := 1; P.Y := 2; Points.Add(P);
    P.X := 3; P.Y := 4; Points.Add(P);
    P.X := 5; P.Y := 6; Points.Add(P);

    for P in Points do
      WriteLn('Point(', P.X, ', ', P.Y, ')');
  finally
    Points.Free;
  end;
end.
