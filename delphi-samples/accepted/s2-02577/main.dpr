program TestRectangle;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, RectangleUnit;

var
  R: Rectangle;
begin
  R := Rectangle.Create(3, 4);
  try
    Writeln('Area: ', R.Area:0:2);
    Writeln(R.ToString);
  finally
    R.Free;
  end;
end.
