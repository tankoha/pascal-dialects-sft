program PrimeSum;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TPrime = (P2, P3, P5, P7, P11, P13);
  TPrimeSet = set of TPrime;

function SumPrimes(Primes: TPrimeSet): Integer;
var
  P: TPrime;
begin
  Result := 0;
  for P in Primes do
    case P of
      P2: Result := Result + 2;
      P3: Result := Result + 3;
      P5: Result := Result + 5;
      P7: Result := Result + 7;
      P11: Result := Result + 11;
      P13: Result := Result + 13;
    end;
end;

var
  PrimeSet: TPrimeSet;
begin
  PrimeSet := [P2, P5];
  Writeln(SumPrimes(PrimeSet));
end.
