program SimpleCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Defaults, System.Math;

type
  TCalculator = class
  private
    FMemory: Double;
  public
    constructor Create;
    procedure Add(Value: Double);
    procedure Subtract(Value: Double);
    procedure Multiply(Value: Double);
    procedure Divide(Value: Double);
    procedure Clear;
    function Recall: Double;
  end;

{ TCalculator }

constructor TCalculator.Create;
begin
  FMemory := 0;
end;

procedure TCalculator.Add(Value: Double);
begin
  FMemory := FMemory + Value;
  WriteLn('Result: ', Format('%.2f', [FMemory]));
end;

procedure TCalculator.Subtract(Value: Double);
begin
  FMemory := FMemory - Value;
  WriteLn('Result: ', Format('%.2f', [FMemory]));
end;

procedure TCalculator.Multiply(Value: Double);
begin
  FMemory := FMemory * Value;
  WriteLn('Result: ', Format('%.2f', [FMemory]));
end;

procedure TCalculator.Divide(Value: Double);
begin
  if Value = 0 then
    WriteLn('Error: Division by zero')
  else
  begin
    FMemory := FMemory / Value;
    WriteLn('Result: ', Format('%.2f', [FMemory]));
  end;
end;

procedure TCalculator.Clear;
begin
  FMemory := 0;
  WriteLn('Memory cleared');
end;

function TCalculator.Recall: Double;
begin
  Result := FMemory;
  WriteLn('Memory: ', Format('%.2f', [Result]));
end;

var
  Calculator: TCalculator;
begin
  Calculator := TCalculator.Create;
  try
    Calculator.Add(5);
    Calculator.Subtract(3);
    Calculator.Multiply(2);
    Calculator.Divide(4);
    Calculator.Clear;
    Calculator.Recall;
  finally
    Calculator.Free;
  end;
end.
