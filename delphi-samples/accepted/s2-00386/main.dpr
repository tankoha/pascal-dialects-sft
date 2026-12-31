program BoxVolume;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

var
  Width, Height, Depth, Volume: Integer;
begin
  ReadLn(Width, Height, Depth);
  Volume := Width * Height * Depth;
  WriteLn(Volume);
end.
