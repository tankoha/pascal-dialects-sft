program CalculateAverage;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TCalculationStep = (ReadInputs, CalculateSum, CalculateAverage, PrintResult);

var
  Step: TCalculationStep;
  A, B, C, Sum, Avg: Double;
begin
  A := 1.5;
  B := 3.7;
  C := 4.8;

  for Step := ReadInputs to PrintResult do
  begin
    case Step of
      ReadInputs: ;
      CalculateSum:
        begin
          Sum := A + B + C;
        end;
      CalculateAverage:
        begin
          Avg := Sum / 3;
        end;
      PrintResult:
        begin
          WriteLn('Average: ', Format('%.2f', [Avg]));
        end;
    end;
  end;
end.
