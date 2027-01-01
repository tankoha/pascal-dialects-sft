program Rectangles;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TRectangle = record
    Width, Height: Double;
    function Perimeter: Double;
    procedure Print;
  end;

function TRectangle.Perimeter: Double;
begin
  Result := 2 * (Width + Height);
end;

procedure TRectangle.Print;
begin
  WriteLn('Rectangle: width=', Width:0:2, ' height=', Height:0:2, ' perimeter=', Perimeter:0:2);
end;

var
  Rects: TList<TRectangle>;
  R: TRectangle;
begin
  Rects := TList<TRectangle>.Create;
  try
    R.Width := 3.5; R.Height := 4.2; Rects.Add(R);
    R.Width := 5.0; R.Height := 5.0; Rects.Add(R);
    R.Width := 2.1; R.Height := 6.7; Rects.Add(R);

    for var R in Rects do
      R.Print;
  finally
    Rects.Free;
  end;
end.
