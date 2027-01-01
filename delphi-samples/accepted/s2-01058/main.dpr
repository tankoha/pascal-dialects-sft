program AverageCalculation;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TNumberList = TList<Double>;

var
  Numbers: TNumberList;
  Sum: Double;
  i: Integer;
begin
  Numbers := TNumberList.Create;
  try
    Numbers.Add(1.5);
    Numbers.Add(2.5);
    Numbers.Add(3.5);
    Numbers.Add(4.5);

    Sum := 0.0;
    for i := 0 to Numbers.Count - 1 do
      Sum := Sum + Numbers[i];

    if Numbers.Count > 0 then
      Writeln('Average: ', Sum / Numbers.Count : 0:2)
    else
      Writeln('Average: 0.00');
  finally
    Numbers.Free;
  end;
end.
