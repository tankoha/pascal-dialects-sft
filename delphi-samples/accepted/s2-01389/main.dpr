program SumCalculation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TNumberList = record
    Numbers: array of Integer;
    function Calculate: Integer;
  end;

function TNumberList.Calculate: Integer;
var
  I: Integer;
  Sum: Integer;
begin
  Sum := 0;
  for I := Low(Numbers) to High(Numbers) do
    Sum := Sum + Numbers[I];

  if Sum >= 100 then
    Result := Sum - 100
  else
    Result := Sum;
end;

var
  List: TNumberList;
  I: Integer;
begin
  List.Numbers := [10, 20, 30, 40];
  Writeln(List.Calculate);
end.
