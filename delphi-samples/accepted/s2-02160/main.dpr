program TestRectangle;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, RectangleUnit;

var
  Rects: TList<TRectangle>;
  R: TRectangle;
  Total: Integer;
begin
  Rects := TList<TRectangle>.Create;
  try
    R.Width := 3; R.Height := 4; Rects.Add(R);
    R.Width := 5; R.Height := 6; Rects.Add(R);

    Total := 0;
    for R in Rects do
    begin
      Writeln('Area: ', TRectangle.Area(R));
      Total := Total + TRectangle.Area(R);
    end;
    Writeln('Total area: ', Total);
  finally
    Rects.Free;
  end;
end.
