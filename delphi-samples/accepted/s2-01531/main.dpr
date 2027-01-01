program PrimesWithSets;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TPrimeSet = set of 1..100;

var
  primes: TPrimeSet;
  i, j: Integer;
begin
  // Initialize the set with all numbers from 1 to 100
  for i := 1 to 100 do
    Include(primes, i);

  // Sieve of Eratosthenes
  for i := 2 to Trunc(Sqrt(100)) do
    if i in primes then
      begin
        j := i * i;
        while j <= 100 do
        begin
          Exclude(primes, j);
          j := j + i;
        end;
      end;

  // Print the primes
  for var p := 2 to 100 do  // Start from 2 to exclude 1
    if p in primes then
      Writeln(p);
end.
