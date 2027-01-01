program RectangleAreas;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

var
  Width, Height: Integer;
begin
  while not SeekEof do
  begin
    Read(Width);
    Read(Height);
    Writeln(Width * Height);
  end;
end.
