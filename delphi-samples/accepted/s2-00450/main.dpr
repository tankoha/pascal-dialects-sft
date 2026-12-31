program AverageCalculator;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TNumberList = record
    Numbers: TList<Double>;
    procedure Add(Number: Double);
    function Average: Double;
  end;

procedure TNumberList.Add(Number: Double);
begin
  if Numbers = nil then
    Numbers := TList<Double>.Create;
  Numbers.Add(Number);
end;

function TNumberList.Average: Double;
begin
  if Numbers = nil then
    Result := 0
  else if Numbers.Count = 0 then
    Result := 0
  else
  begin
    var sum: Double := 0;
    for var i := 0 to Numbers.Count - 1 do
      sum := sum + Numbers[i];
    Result := sum / Numbers.Count;
  end;
end;

var
  numbers: TNumberList;
  avg: Double;
begin
  numbers.Add(3.5);
  numbers.Add(4.0);
  numbers.Add(3.5);

  avg := numbers.Average;
  Writeln(Format('%.2f', [avg]));

  if numbers.Numbers <> nil then
    numbers.Numbers.Free;
end.
