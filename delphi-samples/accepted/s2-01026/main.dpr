program CircleArea;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TCircle = record
    Radius: Double;
    function Area: Double;
  end;

function TCircle.Area: Double;
begin
  Result := Pi * Radius * Radius;
end;

var
  Circle: TCircle;
begin
  Circle.Radius := 5.0;
  Writeln('Area: ', Format('%.2f', [Circle.Area]));
end.
