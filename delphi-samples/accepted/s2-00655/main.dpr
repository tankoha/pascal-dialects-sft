program CircleArea;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

var
  Radius: Double;
begin
  Radius := 5.0;
  var Area := pi * Radius * Radius;
  Writeln('Area: ', Format('%0.2f', [Area]));
end.
