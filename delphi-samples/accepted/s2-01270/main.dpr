program GCDCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IGCDCalculator = interface
    ['{0E123456-7890-1234-5678-901234567890}']
    function CalculateGCD(A, B: Integer): Integer;
  end;

  EInvalidInputException = class(Exception)
  end;

  TGCDCalculator = class(TInterfacedObject, IGCDCalculator)
  public
    function CalculateGCD(A, B: Integer): Integer;
  end;

{ TGCDCalculator }

function TGCDCalculator.CalculateGCD(A, B: Integer): Integer;
begin
  if (A <= 0) or (B <= 0) then
    raise EInvalidInputException.Create('Input must be positive integers');
  Result := 0;
  while B <> 0 do
  begin
    Result := B;
    B := A mod B;
    A := Result;
  end;
end;

var
  Calculator: IGCDCalculator;
begin
  Calculator := TGCDCalculator.Create;
  try
    Writeln(Calculator.CalculateGCD(48, 18));
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end.
