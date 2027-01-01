program LargestRectangleArea;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

var
  count: Integer;
  length, width, area, maxArea: Integer;
  i: Integer;
begin
  ReadLn(count);
  maxArea := 0;
  for i := 1 to count do
  begin
    ReadLn(length);
    ReadLn(width);
    area := length * width;
    if area > maxArea then
      maxArea := area;
  end;
  WriteLn(maxArea);
end.
