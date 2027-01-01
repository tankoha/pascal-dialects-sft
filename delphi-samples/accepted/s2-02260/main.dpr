program TestDistance;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, Geometry;

var
  P1, P2: array of Integer;
begin
  P1 := [3, 4];
  P2 := [0, 0];
  Writeln('Distance: ', TUtils.Distance<Integer>(P1, P2));
end.
