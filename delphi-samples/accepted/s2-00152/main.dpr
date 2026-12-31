program SumCalculatorDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TDoubleProc = reference to procedure(var Value: Integer);
  SumCalculator = class
  public
    class function CalculateSum(Numbers: TList<Integer>; Multiply: TDoubleProc): Integer;
  end;

{ SumCalculator }

class function SumCalculator.CalculateSum(Numbers: TList<Integer>; Multiply: TDoubleProc): Integer;
var
  Sum: Integer;
  Number: Integer;
  I: Integer;
begin
  Sum := 0;
  for I := 0 to Numbers.Count - 1 do
  begin
    Number := Numbers[I];
    Multiply(Number);
    Sum := Sum + Number;
  end;
  Result := Sum;
end;

var
  Numbers: TList<Integer>;
  Calculator: SumCalculator;
begin
  Numbers := TList<Integer>.Create;
  try
    Numbers.Add(1);
    Numbers.Add(2);
    Numbers.Add(3);
    Calculator := SumCalculator.Create;
    try
      Writeln(Calculator.CalculateSum(Numbers, procedure(var Value: Integer)
        begin
          Value := Value * 2;
        end));
    finally
      Calculator.Free;
    end;
  finally
    Numbers.Free;
  end;
end.
