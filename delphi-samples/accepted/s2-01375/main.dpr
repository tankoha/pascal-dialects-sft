program SumOfPrimes;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TPrimeCheck = record
    N: Integer;
    IsPrime: Boolean;
  end;

function IsPrime(N: Integer): Boolean;
var
  I: Integer;
begin
  if N < 2 then
    Exit(False);
  if N = 2 then
    Exit(True);
  if (N mod 2) = 0 then
    Exit(False);
  for I := 3 to Trunc(Sqrt(N)) + 1 do
    if (N mod I) = 0 then
      Exit(False);
  IsPrime := True;
end;

var
  PC: TPrimeCheck;
  Sum: Integer;
  I: Integer;
begin
  PC.N := 10;
  PC.IsPrime := IsPrime(PC.N);
  WriteLn('Number ', PC.N, ' is ', PC.IsPrime);
  Sum := 0;
  for I := 2 to PC.N - 1 do
    if IsPrime(I) then
      Sum := Sum + I;
  WriteLn('Sum of primes below ', PC.N, ' is ', Sum);
end.
