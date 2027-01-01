program Primes;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

function IsPrime(N: Integer): Boolean;
var
  I: Integer;
begin
  if N <= 1 then
    Exit(False);
  if N = 2 then
    Exit(True);
  if N mod 2 = 0 then
    Exit(False);
  for I := 3 to Trunc(Sqrt(N)) + 1 do
  begin
    if N mod I = 0 then
      Exit(False);
  end;
  Result := True;
end;

function SumPrimes(N: Integer): Integer;
var
  I: Integer;
  Sum: Integer;
begin
  Sum := 0;
  for I := 2 to N do
  begin
    if IsPrime(I) then
      Sum := Sum + I;
  end;
  Result := Sum;
end;

var
  N: Integer;
begin
  N := 10;
  Writeln(SumPrimes(N));
end.
