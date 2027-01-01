program RectangleAreas;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TRectangle = record
    Width, Height: Integer;
    function Area: Integer;
  end;

function TRectangle.Area: Integer;
begin
  Result := Width * Height;
end;

var
  Count: Integer;
  Rect: TRectangle;
  TotalArea: Integer;
begin
  ReadLn(Count);
  TotalArea := 0;
  for var I := 0 to Count - 1 do
  begin
    Read(Rect.Width);
    Read(Rect.Height);
    TotalArea := TotalArea + Rect.Area;
  end;
  WriteLn(TotalArea);
end.
