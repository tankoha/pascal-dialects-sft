program Rectangles;
{$APPTYPE CONSOLE}
uses
  System.SysUtils, System.Generics.Collections;
type
  TPoint = record
    X, Y: Integer;
  end;

  TBox = record
    Left, Top, Width, Height: Integer;
    function Area: Integer;
    function Contains(X, Y: Integer): Boolean;
  end;

function TBox.Area: Integer;
begin
  Result := Width * Height;
end;

function TBox.Contains(X, Y: Integer): Boolean;
begin
  Result := (X >= Left) and (X < Left + Width) and (Y >= Top) and (Y < Top + Height);
end;

function MakeBox(L, T, W, H: Integer): TBox;
begin
  Result.Left := L;
  Result.Top := T;
  Result.Width := W;
  Result.Height := H;
end;

var
  Boxes: TList<TBox>;
  B: TBox;
  Points: array[1..3] of TPoint;
  P: TPoint;
  Count: Integer;
begin
  Boxes := TList<TBox>.Create;
  try
    Boxes.Add(MakeBox(0, 0, 4, 3));
    Boxes.Add(MakeBox(2, 1, 5, 5));
    Boxes.Add(MakeBox(8, 8, 2, 2));
    for B in Boxes do
      WriteLn('Area: ', B.Area);
    Points[1].X := 3; Points[1].Y := 2;
    Points[2].X := 6; Points[2].Y := 5;
    Points[3].X := 9; Points[3].Y := 9;
    for var I := 1 to 3 do
    begin
      P := Points[I];
      Count := 0;
      for B in Boxes do
        if B.Contains(P.X, P.Y) then
          Inc(Count);
      WriteLn('(', P.X, ',', P.Y, '): ', Count);
    end;
  finally
    Boxes.Free;
  end;
end.
