program PrimeCount;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TPrimes = set of 2..100;

function CountPrimes(const Range: TPrimes): Integer;
var
  Count: Integer;
begin
  Count := 0;
  for var Prime in Range do
    Count := Count + 1;
  Result := Count;
end;

var
  Primes: TPrimes;
begin
  Primes := [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97];
  var Count := CountPrimes([10..50] * Primes);
  Writeln('Count of primes between 10 and 50: ', Count);
end.
