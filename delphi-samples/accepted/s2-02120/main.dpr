program TestVectorMath;

{$APPTYPE CONSOLE}

uses
  VectorMath, System.SysUtils;

var
  V1, V2, Sum: TVector;
  Dot: Integer;
begin
  V1.X := 1; V1.Y := 2;
  V2.X := 3; V2.Y := 4;

  Sum := TVectorOps.Add(V1, V2);
  Dot := TVectorOps.DotProduct(V1, V2);

  WriteLn('Sum: (', Sum.X, ', ', Sum.Y, ')');
  WriteLn('Dot product: ', Dot);
end.
