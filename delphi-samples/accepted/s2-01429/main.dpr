program PrimeSum;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  PrimeCalculator = class
  public
    function IsPrime(Number: Integer): Boolean;
  end;

{ PrimeCalculator }

function PrimeCalculator.IsPrime(Number: Integer): Boolean;
var
  i: Integer;
begin
  if Number <= 1 then
    Result := False
  else if Number = 2 then
    Result := True
  else if (Number mod 2) = 0 then
    Result := False
  else
  begin
    Result := True;
    for i := 3 to Trunc(Sqrt(Number)) + 1 do
      if (Number mod i) = 0 then
      begin
        Result := False;
        Break;
      end;
  end;
end;

var
  Calculator: PrimeCalculator;
  Primes: TList<Integer>;
  Sum: Integer;
  i: Integer;
begin
  Calculator := PrimeCalculator.Create;
  try
    Primes := TList<Integer>.Create;
    try
      for i := 2 to 1000 do
        if Calculator.IsPrime(i) then
          Primes.Add(i);

      Sum := 0;
      for i := 0 to Primes.Count - 1 do
        Sum := Sum + Primes[i];

      WriteLn(Sum);
    finally
      Primes.Free;
    end;
  finally
    Calculator.Free;
  end;
end.
