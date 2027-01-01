program GCDCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  NumberOperation = class
  public
    function Calculate(A, B: Integer): Integer; virtual;
  end;

  GCDCalculator = class(NumberOperation)
  public
    function Calculate(A, B: Integer): Integer; override;
  end;

{ NumberOperation }

function NumberOperation.Calculate(A, B: Integer): Integer;
begin
  Result := 0;
end;

{ GCDCalculator }

function GCDCalculator.Calculate(A, B: Integer): Integer;
var
  Temp: Integer;
begin
  Result := A;
  while B <> 0 do
  begin
    Temp := B;
    B := Result mod B;
    Result := Temp;
  end;
end;

var
  Calculator: GCDCalculator;
  GCD: Integer;
begin
  Calculator := GCDCalculator.Create;
  try
    GCD := Calculator.Calculate(48, 18);
    Writeln('GCD of 48 and 18 is: ', GCD);
  finally
    Calculator.Free;
  end;
end.
