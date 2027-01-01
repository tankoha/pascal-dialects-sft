program Average;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

var
  Numbers: array of Double;
  Sum: Double;
begin
  Numbers := [1.0, 2.0, 3.0, 4.0, 5.0];

  Sum := 0.0;
  for var I := 0 to High(Numbers) do
    Sum := Sum + Numbers[I];

  if Length(Numbers) > 0 then
    Writeln(FloatToStrF(Sum / Length(Numbers), ffFixed, 10, 2));
end.
