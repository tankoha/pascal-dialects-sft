program FloatingAverage;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TNumberList = TList<Double>;

var
  Numbers: TNumberList;
  I: Integer;
  Sum, Avg: Double;
begin
  Numbers := TNumberList.Create;
  try
    Numbers.Add(10.5);
    Numbers.Add(20.75);
    Numbers.Add(30.2);
    Numbers.Add(40.6);
    Numbers.Add(50.875);

    for I := 0 to Numbers.Count - 1 do
      Writeln(Numbers[I]:0:2);

    Sum := 0.0;
    for I := 0 to Numbers.Count - 1 do
      Sum := Sum + Numbers[I];
    Avg := Sum / Numbers.Count;
    Writeln('Average: ' + FloatToStrF(Avg, ffFixed, 10, 2));
  finally
    Numbers.Free;
  end;
end.
