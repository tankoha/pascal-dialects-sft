program MedianFinder;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TNumberList = class(TList<Integer>)
  end;

var
  Numbers: TNumberList;
  Median: Double;
begin
  Numbers := TNumberList.Create;
  try
    Numbers.Add(1);
    Numbers.Add(2);
    Numbers.Add(3);
    Numbers.Add(4);
    Numbers.Add(5);
    Numbers.Add(6);

    Numbers.Sort;

    if Odd(Numbers.Count) then
      Median := Numbers[Numbers.Count div 2]
    else
      Median := (Numbers[(Numbers.Count div 2) - 1] + Numbers[Numbers.Count div 2]) / 2.0;

    WriteLn(Median:0:1);
  finally
    Numbers.Free;
  end;
end.
