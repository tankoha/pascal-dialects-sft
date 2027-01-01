program RectangleArea;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TRectangle = record
    Left, Top, Right, Bottom: Integer;
    function Area: Integer;
  end;

function TRectangle.Area: Integer;
begin
  Result := (Right - Left) * (Bottom - Top);
end;

var
  Rect: TRectangle;
begin
  Rect.Left := 10; Rect.Top := 20; Rect.Right := 30; Rect.Bottom := 40;
  WriteLn('Area: ', Rect.Area);
end.
