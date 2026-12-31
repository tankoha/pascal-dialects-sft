program Rectangles;
{$APPTYPE CONSOLE}
uses
  System.SysUtils, System.Generics.Collections;
type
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
  Points: array[0..2] of Integer = (3, 2, 6, 5, 9, 9);
  X, Y, Count: Integer;
begin
  Boxes := TList<TBox>.Create;
  try
    Boxes.Add(MakeBox(0, 0, 4, 3));
    Boxes.Add(MakeBox(2, 1, 5, 5));
    Boxes.Add(MakeBox(8, 8, 2, 2));
    for B in Boxes do
      WriteLn('Area: ', B.Area);

    for var i := 0 to 2 do
    begin
      X := Points[i * 2];
      Y := Points[i * 2 + 1];
      Count := 0;
      for B in Boxes do
        if B.Contains(X, Y) then
          Inc(Count);
      WriteLn('(', X, ',', Y, '): ', Count);
    end;
  finally
    Boxes.Free;
  end;
end.
