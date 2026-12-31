program GCD;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TGCDCalculator = class
  public
    class function CalculateGCD(a, b: Integer): Integer;
  end;

class function TGCDCalculator.CalculateGCD(a, b: Integer): Integer;
begin
  if b = 0 then
    Result := a
  else
    Result := CalculateGCD(b, a mod b);
end;

var
  GCDCalculator: TGCDCalculator;
begin
  GCDCalculator := TGCDCalculator.Create;
  try
    Writeln('GCD of 48 and 18 is: ', GCDCalculator.CalculateGCD(48, 18));
    Writeln('GCD of 60 and 48 is: ', GCDCalculator.CalculateGCD(60, 48));
  finally
    GCDCalculator.Free;
  end;
end.
