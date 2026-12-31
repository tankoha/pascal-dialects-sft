program CalculatorDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TCalculator = class
  public
    function Evaluate(const Values: TList<Integer>; const Combine: TFunc<Integer, Integer, Integer>): Integer;
  end;

{ TCalculator }

function TCalculator.Evaluate(const Values: TList<Integer>; const Combine: TFunc<Integer, Integer, Integer>): Integer;
var
  ResultValue: Integer;
  i: Integer;
begin
  if Values.Count = 0 then
  begin
    Result := 0;
    Exit;
  end;

  ResultValue := Values[0];
  for i := 1 to Values.Count - 1 do
  begin
    ResultValue := Combine(ResultValue, Values[i]);
  end;
  Result := ResultValue;
end;

var
  Calc: TCalculator;
  Numbers: TList<Integer>;
begin
  Calc := TCalculator.Create;
  Numbers := TList<Integer>.Create;
  try
    Numbers.Add(1);
    Numbers.Add(2);
    Numbers.Add(3);
    Numbers.Add(4);

    Writeln(Calc.Evaluate(Numbers, function(A, B: Integer): Integer
      begin
        Result := A + B;
      end));

    Writeln(Calc.Evaluate(Numbers, function(A, B: Integer): Integer
      begin
        Result := A * B;
      end));

    Writeln(Calc.Evaluate(Numbers, function(A, B: Integer): Integer
      begin
        Result := A > B then A else B;
      end));

  finally
    Numbers.Free;
    Calc.Free;
  end;
end.
