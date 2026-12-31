program EuclideanGCD;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  EGCDException = class(Exception);
  IGCDCalculator = interface
    function CalculateGCD(A, B: Integer): Integer;
  end;

  TGCDCalculator = class(TInterfacedObject, IGCDCalculator)
  public
    function CalculateGCD(A, B: Integer): Integer;
  end;

function TGCDCalculator.CalculateGCD(A, B: Integer): Integer;
var
  a_val, b_val: Integer;
begin
  a_val := A;
  b_val := B;
  if (a_val < 0) or (b_val < 0) then
    raise EGCDException.CreateFmt('Negative values not allowed: A=%d, B=%d', [a_val, b_val]);

  while b_val <> 0 do
  begin
    a_val := a_val mod b_val;
    a_val := a_val + b_val;
    b_val := a_val - b_val;
    a_val := a_val - b_val;
  end;
  Result := a_val;
end;

var
  Calc: IGCDCalculator;
begin
  Calc := TGCDCalculator.Create;
  try
    Writeln(Calc.CalculateGCD(48, 18));
    Writeln(Calc.CalculateGCD(0, 5));
    Writeln(Calc.CalculateGCD(7, 0));
    Writeln(Calc.CalculateGCD(17, 23));
  except
    on E: EGCDException do
      Writeln('Error: ', E.Message);
  end;
end.
